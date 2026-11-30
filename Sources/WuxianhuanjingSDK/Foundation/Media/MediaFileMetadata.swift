//
//  MediaFileMetadata.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

/// The video, audio, and timeline metadata of a local media file.
struct MediaFileMetadata: Equatable, Sendable {

    /// The encoded video width, in pixels.
    let width: Int

    /// The encoded video height, in pixels.
    let height: Int

    /// The rotation from encoded pixels to display orientation.
    let rotation: VideoRotation

    /// The media duration, in seconds.
    let durationSeconds: Double

    /// Whether the file contains an audio track.
    let hasAudio: Bool
}
