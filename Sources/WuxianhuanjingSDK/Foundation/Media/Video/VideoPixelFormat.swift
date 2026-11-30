//
//  VideoPixelFormat.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

/// A pixel format supported by video frames.
enum VideoPixelFormat: String, CaseIterable, Sendable {

    /// Planar 4:2:0 with separate Y, U, and V planes.
    case i420

    /// Biplanar 4:2:0 with Y and interleaved UV planes.
    case nv12

    /// Biplanar 4:2:0 with Y and interleaved VU planes.
    case nv21

    /// Red, green, blue, and alpha pixels.
    case rgba

    /// Blue, green, red, and alpha pixels.
    case bgra

    /// Alpha, red, green, and blue pixels.
    case argb
}
