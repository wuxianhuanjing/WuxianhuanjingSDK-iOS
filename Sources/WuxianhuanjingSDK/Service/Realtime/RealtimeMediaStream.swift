//
//  RealtimeMediaStream.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

/// A realtime stream containing local input or remote generation.
public struct RealtimeMediaStream: Sendable {

    /// The media stream identifier.
    public let id: String

    /// The stream's video track.
    public let videoTrack: RealtimeVideoTrack?
}
