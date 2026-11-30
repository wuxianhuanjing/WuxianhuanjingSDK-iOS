//
//  StorageConfiguration.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

/// The endpoint, bucket, and temporary credentials for object storage.
struct StorageConfiguration: Equatable, Sendable {

    /// The COS bucket name.
    let bucket: String

    /// The COS bucket region.
    let region: String

    /// The object storage endpoint.
    let endpoint: String

    /// The request's temporary credentials.
    let credential: StorageCredential
}
