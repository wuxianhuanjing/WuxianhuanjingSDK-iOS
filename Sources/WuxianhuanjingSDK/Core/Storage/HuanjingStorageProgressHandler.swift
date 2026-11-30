//
//  HuanjingStorageProgressHandler.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

import Foundation

/// A handler for file upload or download progress.
///
/// Downloads with an unknown content length report a zero `totalUnitCount` until completion.
///
/// - Parameter progress: The completed and total transfer byte counts.
public typealias HuanjingStorageProgressHandler = @Sendable (Progress) -> Void
