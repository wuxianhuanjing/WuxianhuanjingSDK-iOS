//
//  StorageProgressListener.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

/// A handler for completed and total transfer byte counts.
///
/// The total is zero while a download's content length is unknown and is resolved on completion.
typealias StorageProgressListener =
    @Sendable (
        _ completedBytes: Int64,
        _ totalBytes: Int64
    ) -> Void
