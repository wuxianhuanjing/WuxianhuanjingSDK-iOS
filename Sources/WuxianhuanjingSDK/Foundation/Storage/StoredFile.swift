//
//  StoredFile.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

import Foundation

/// The result of a completed object upload.
struct StoredFile: Equatable, Sendable {

    /// The uploaded object's remote URL.
    let url: URL

    /// The object key within the bucket.
    let objectKey: String

    /// The ETag returned by object storage.
    let etag: String?
}
