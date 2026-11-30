//
//  VideoRotation.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

/// The clockwise rotation applied to a video frame.
enum VideoRotation: Int, CaseIterable, Sendable {

    /// No rotation.
    case rotation0 = 0

    /// A 90-degree rotation.
    case rotation90 = 90

    /// A 180-degree rotation.
    case rotation180 = 180

    /// A 270-degree rotation.
    case rotation270 = 270
}
