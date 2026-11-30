//
//  StorageUploadSource.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

import Foundation

/// The data or local file used for an object upload.
enum StorageUploadSource: Equatable, Sendable {

    /// Uploads in-memory data.
    case data(Data)

    /// Uploads a local file.
    case file(URL)
}
