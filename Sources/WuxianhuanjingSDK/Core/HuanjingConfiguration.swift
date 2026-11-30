//
//  HuanjingConfiguration.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

import Foundation

/// The credentials, service environment, and logging options for an Huanjing client.
public struct HuanjingConfiguration: Equatable, Sendable {

    /// The API key used to access Huanjing services.
    public let apiKey: String

    /// The service environment and log detail language: Chinese for China, English for global.
    ///
    /// The most recently created client determines the log language for all clients.
    public let environment: HuanjingEnvironment

    /// The enabled log categories. An empty set disables logging.
    public let loggerOptions: HuanjingLoggerOption

    /// Creates a client configuration.
    public init(
        apiKey: String,
        environment: HuanjingEnvironment = .china,
        loggerOptions: HuanjingLoggerOption = []
    ) {
        let resolvedApiKey = apiKey.trimmingCharacters(
            in: .whitespacesAndNewlines
        )
        self.apiKey = resolvedApiKey
        self.environment = environment
        self.loggerOptions = loggerOptions
    }

    /// Verifies that the API key is not empty.
    ///
    /// - Throws: An `HuanjingError` if the API key is empty.
    public func validate() throws {
        guard !apiKey.isEmpty else {
            throw HuanjingError(
                code: .invalidAPIKey,
                message: "API key cannot be empty"
            )
        }
    }
}
