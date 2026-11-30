//
//  HuanjingOpenPlatform.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

import Foundation

/// 客户端令牌（`ct_` 开头）：由你的服务端调用 `POST /open/v1/client-tokens` 签发。
public struct HuanjingClientToken: Sendable, Equatable {

    /// 令牌。
    public let token: String

    /// 过期时间；提供后 SDK 会在过期前自动刷新，未知时为 `nil`。
    public let expiresAt: Date?

    public init(token: String, expiresAt: Date? = nil) {
        self.token = token
        self.expiresAt = expiresAt
    }
}

/// 向你自己的服务端取客户端令牌。不要把 API 密钥（`mk_` 开头）放进 App。
public typealias HuanjingTokenProvider = @Sendable () async throws -> HuanjingClientToken

/// 服务地址。SDK 的所有控制面请求都发到 `{baseURL}/open/v1/sdk`。
public enum HuanjingEndpoint {

    /// 默认服务地址。
    public static let defaultBaseURL = URL(string: "https://api.wuxianhuanjing.com")!

    /// SDK 代理路径。
    public static let sdkProxyPath = "/open/v1/sdk"

    /// SDK 当前使用的接口根地址（由 HuanjingEnvironment 读取）。
    public static var apiBaseURL: URL {
        EndpointStore.shared.apiBaseURL
    }

    /// 设置服务地址。必须是 https；本机调试可以用 http://localhost 或 http://127.0.0.1。
    public static func configure(baseURL: URL) throws {
        var text = baseURL.absoluteString
        while text.hasSuffix("/") { text.removeLast() }
        guard let url = URL(string: text + sdkProxyPath),
              let host = url.host, !host.isEmpty,
              let scheme = url.scheme?.lowercased()
        else {
            throw HuanjingError(code: .invalidConfiguration, message: "baseURL 无效：\(baseURL.absoluteString)")
        }
        let local = host == "localhost" || host == "127.0.0.1"
        guard scheme == "https" || (local && scheme == "http") else {
            throw HuanjingError(code: .invalidConfiguration, message: "baseURL 必须使用 https（本机调试可用 http://localhost）")
        }
        EndpointStore.shared.apiBaseURL = url
    }
}

/// 接口根地址的存储（加锁，任意线程可读写）。
final class EndpointStore: @unchecked Sendable {

    static let shared = EndpointStore()

    private let lock = NSLock()
    private var value = URL(string: "https://api.wuxianhuanjing.com/open/v1/sdk")!

    var apiBaseURL: URL {
        get { lock.locked { value } }
        set { lock.locked { value = newValue } }
    }
}

/// 当前客户端令牌。底层每次发请求前调用 `prepare()`（令牌缺失或即将过期时先刷新），请求头读取 `currentToken`。
/// 令牌刷新后不需要重建 Manager，摄像头与正在进行的生成不受影响。
final class ClientTokenStore: @unchecked Sendable {

    static let shared = ClientTokenStore()

    private let lock = NSLock()
    private var provider: HuanjingTokenProvider?
    private var token: HuanjingClientToken?
    private var refreshMargin: TimeInterval = 60
    private var inflight: Task<HuanjingClientToken, Error>?

    /// 请求头里使用的令牌；没有通过 `HuanjingClient.create` 创建客户端时为 `nil`（沿用配置里的 apiKey）。
    var currentToken: String? {
        lock.locked { token?.token }
    }

    func install(provider: @escaping HuanjingTokenProvider, refreshMargin: TimeInterval) {
        lock.locked {
            self.provider = provider
            self.token = nil
            self.refreshMargin = max(0, refreshMargin)
            self.inflight = nil
        }
    }

    /// 令牌缺失或即将过期时刷新；有效期未知时沿用当前令牌。
    /// 已有令牌时刷新失败不抛出：已开始的会话凭过期令牌仍可心跳与结束，开始新会话时由服务端返回 401。
    func prepare() async throws {
        let (needsRefresh, hasToken) = lock.locked { () -> (Bool, Bool) in
            guard provider != nil else { return (false, true) }
            guard let current = token else { return (true, false) }
            guard let expiresAt = current.expiresAt else { return (false, true) }
            return (Date() >= expiresAt.addingTimeInterval(-refreshMargin), true)
        }
        guard needsRefresh else { return }
        do {
            _ = try await refresh()
        } catch {
            if !hasToken { throw error }
        }
    }

    /// 向客户服务端取新令牌；并发调用只发一个请求。
    @discardableResult
    func refresh() async throws -> String {
        let task: Task<HuanjingClientToken, Error> = try lock.locked {
            if let inflight { return inflight }
            guard let provider else {
                throw HuanjingError(code: .invalidConfiguration, message: "请先调用 HuanjingClient.create")
            }
            let created = Task<HuanjingClientToken, Error> {
                let fetched: HuanjingClientToken
                do {
                    fetched = try await provider()
                } catch let error as HuanjingError {
                    throw error
                } catch {
                    throw HuanjingError(code: .invalidAPIKey, message: "获取客户端令牌失败：\(error.localizedDescription)")
                }
                let value = fetched.token.trimmingCharacters(in: .whitespacesAndNewlines)
                guard !value.isEmpty else {
                    throw HuanjingError(code: .invalidAPIKey, message: "tokenProvider 没有返回令牌")
                }
                return HuanjingClientToken(token: value, expiresAt: fetched.expiresAt)
            }
            inflight = created
            return created
        }
        do {
            let fetched = try await task.value
            lock.locked {
                token = fetched
                if inflight == task { inflight = nil }
            }
            return fetched.token
        } catch {
            lock.locked {
                if inflight == task { inflight = nil }
            }
            throw error
        }
    }
}

extension HuanjingClient {

    /// 创建开放平台客户端：先取一次令牌，再把接口地址指向开放平台。同一进程只保留一个客户端（后创建的接管令牌）。
    ///
    /// ```swift
    /// let client = try await HuanjingClient.create {
    ///     let result = try await MyBackend.issueRealtimeToken()   // 你的服务端调用 POST /open/v1/client-tokens
    ///     return HuanjingClientToken(token: result.token, expiresAt: result.expiresAt)
    /// }
    /// let realtime = client.createRealtimeManager(options: RealtimeConfiguration(model: .standard))
    /// ```
    ///
    /// - Parameters:
    ///   - baseURL: 服务地址，默认 `HuanjingEndpoint.defaultBaseURL`。
    ///   - loggerOptions: 日志类别，默认不输出。
    ///   - refreshMargin: 令牌到期前多少秒刷新，默认 60。
    ///   - tokenProvider: 向你的服务端取客户端令牌。
    public static func create(
        baseURL: URL = HuanjingEndpoint.defaultBaseURL,
        loggerOptions: HuanjingLoggerOption = [],
        refreshMargin: TimeInterval = 60,
        tokenProvider: @escaping HuanjingTokenProvider
    ) async throws -> HuanjingClient {
        try HuanjingEndpoint.configure(baseURL: baseURL)
        ClientTokenStore.shared.install(provider: tokenProvider, refreshMargin: refreshMargin)
        let token = try await ClientTokenStore.shared.refresh()
        let configuration = HuanjingConfiguration(apiKey: token, environment: .china, loggerOptions: loggerOptions)
        try configuration.validate()
        return HuanjingClient(configuration: configuration)
    }

    /// 立即重新获取令牌（例如你的服务端轮换了密钥）。
    @discardableResult
    public func refreshToken() async throws -> String {
        try await ClientTokenStore.shared.refresh()
    }
}

extension NSLock {

    /// 加锁执行（`NSLocking.withLock` 需要 iOS 16，SDK 最低支持 iOS 15）。
    func locked<T>(_ body: () throws -> T) rethrows -> T {
        lock()
        defer { unlock() }
        return try body()
    }
}
