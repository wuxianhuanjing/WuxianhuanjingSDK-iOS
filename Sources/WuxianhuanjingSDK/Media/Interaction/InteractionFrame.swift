//
//  InteractionFrame.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

import CoreGraphics

/// An interaction sampled from a video viewport.
struct InteractionFrame: Sendable {

    /// The sampled touch positions relative to the viewport.
    let points: [CGPoint]

    /// The viewport dimensions, in points.
    let viewportSize: CGSize

    /// The view's video content mode.
    let contentMode: VideoContentMode
}
