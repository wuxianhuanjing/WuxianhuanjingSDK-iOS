//
//  RealtimeQualityLevel.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

/// A transport quality level, from highest quality at L1 to lowest bandwidth at L5.
///
/// Quality levels are independent of network quality ratings.
public enum RealtimeQualityLevel: Int, CaseIterable, Sendable {

    /// Level 1, retaining the media baseline dimensions.
    case l1 = 1

    /// Level 2, targeting 90% of the media baseline width and height.
    case l2 = 2

    /// Level 3, targeting 75% of the media baseline width and height.
    case l3 = 3

    /// Level 4, targeting 60% of the media baseline width and height.
    case l4 = 4

    /// Level 5, targeting 50% of the media baseline width and height.
    case l5 = 5
}
