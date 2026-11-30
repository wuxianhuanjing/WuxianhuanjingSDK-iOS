# 无限幻境 iOS SDK

在你的 iOS App 里接入无限幻境的实时视频生成。完整文档见 <https://wuxianhuanjing.com/platform/docs>。

- iOS 15.0+，Swift 6，Xcode 26+。
- 模块名 `WuxianhuanjingSDK`，通过 Swift Package Manager 安装。

## 鉴权

```
你的服务端 ──API 密钥 mk_──▶ POST /open/v1/client-tokens ──▶ 客户端令牌 ct_ ──▶ App 里的 SDK
```

API 密钥只放在你的服务端。App 通过 `tokenProvider` 向你的服务端要客户端令牌；令牌到期前 SDK 会自动再要一次，不会打断正在进行的生成。

## 安装

Swift Package Manager：在 Xcode 里 File › Add Package Dependencies，填入 `https://github.com/wuxianhuanjing/WuxianhuanjingSDK-iOS.git`，选择版本 1.0.2（或更高）。

在 Info.plist 里添加 `NSCameraUsageDescription`（使用麦克风时再加 `NSMicrophoneUsageDescription`）。

## 快速开始

```swift
import WuxianhuanjingSDK

let client = try await HuanjingClient.create {
    // 调用你自己的后端，后端再用 API 密钥调用 POST /open/v1/client-tokens。
    let result = try await MyBackend.issueRealtimeToken()
    return HuanjingClientToken(token: result.token, expiresAt: result.expiresAt)
}

let realtime = client.createRealtimeManager(
    options: RealtimeConfiguration(model: .standard) // 1.1；.lite 为 1.1-Lite
)
// 打开摄像头、开始生成、结束生成的接口见源码中的 HuanjingRealtimeManaging。
```

## 计费

- 按实际连接时长计费：从建立连接开始，到断开连接为止，按秒计；1.1 为 1 积分/秒，1.1-Lite 为 0.6 积分/秒。
- 积分用完（余额不会扣成负数）、到达单次最长时长（默认 3600 秒）或 35 秒没有心跳时，平台结束会话；失联时计费到平台结束会话为止。
- 联调与正式使用的计费规则相同。
