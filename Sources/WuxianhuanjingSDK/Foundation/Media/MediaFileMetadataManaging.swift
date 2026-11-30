//
//  MediaFileMetadataManaging.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

import Foundation

/// An interface for local media metadata.
protocol MediaFileMetadataManaging: Sendable {

    /// Reads video dimensions, orientation, duration, and audio availability.
    ///
    /// - Parameter fileURL: The URL of a readable local video file.
    ///
    /// - Returns: The metadata needed to prepare a local video stream.
    ///
    /// - Throws: An error if the file is unreadable, lacks video, or has invalid metadata.
    func readMetadata(
        fileURL: URL
    ) async throws -> MediaFileMetadata
}
