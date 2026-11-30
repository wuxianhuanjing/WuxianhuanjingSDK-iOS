//
//  StorageCredential.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

/// Temporary credentials for an object storage request.
struct StorageCredential: Equatable, Sendable {

    /// The temporary access key identifier.
    let accessKeyID: String

    /// The temporary secret access key.
    let secretAccessKey: String

    /// The temporary session token.
    let sessionToken: String
}
