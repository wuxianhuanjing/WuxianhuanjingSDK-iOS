//
//  EncodingControlling.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

/// An interface for realtime encoder configuration.
protocol EncodingControlling: Sendable {

    /// Validates and applies a resolved encoder configuration.
    ///
    /// - Parameter videoFormat: The 4-aligned dimensions, frame rate, optional bitrate bounds, and
    ///   encoding preference.
    ///
    /// - Throws: An error if the format, bitrate resolution, or RTC configuration fails.
    func configure(
        _ videoFormat: RealtimeVideoFormat
    ) throws
}
