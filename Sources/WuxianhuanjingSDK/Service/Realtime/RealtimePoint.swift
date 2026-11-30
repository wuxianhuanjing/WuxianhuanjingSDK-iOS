//
//  RealtimePoint.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

/// A normalized media point, from top-left `(0, 0)` to bottom-right `(1, 1)`.
struct RealtimePoint: Equatable, Sendable {

    /// The normalized horizontal position within the full media width, in `[0, 1]`.
    let x: Double

    /// The normalized vertical position within the full media height, in `[0, 1]`.
    let y: Double
}
