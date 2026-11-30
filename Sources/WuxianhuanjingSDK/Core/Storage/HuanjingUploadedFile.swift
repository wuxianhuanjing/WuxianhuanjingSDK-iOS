//
//  HuanjingUploadedFile.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

import Foundation

/// A remote file produced by a successful upload.
public struct HuanjingUploadedFile: Equatable, Sendable {

    /// The URL used to access the remote file.
    public let url: URL

    /// The file's object storage key.
    public let objectKey: String

    /// The entity tag returned by object storage, if available.
    public let etag: String?

    /// Creates an upload result.
    init(
        url: URL,
        objectKey: String,
        etag: String?
    ) {
        self.url = url
        self.objectKey = objectKey
        self.etag = etag
    }
}
