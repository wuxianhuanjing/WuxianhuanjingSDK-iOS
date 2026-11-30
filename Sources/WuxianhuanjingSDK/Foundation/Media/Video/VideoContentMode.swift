//
//  VideoContentMode.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

/// The layout of video content within a rendering view.
public enum VideoContentMode: String, CaseIterable, Sendable {

    /// Preserves the full frame, allowing empty space.
    case fit

    /// Fills the view, cropping the frame when necessary.
    case fill
}
