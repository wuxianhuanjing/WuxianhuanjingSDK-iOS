//
//  RealtimeMediaSource.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

/// A local media source for realtime generation.
public enum RealtimeMediaSource: String, CaseIterable, Sendable {

    /// Camera input.
    case camera

    /// Video file input.
    case video

    /// Image input.
    case image

    /// Video frames supplied by your app.
    case external
}
