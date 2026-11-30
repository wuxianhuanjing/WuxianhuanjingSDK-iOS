//
//  StreamID.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

/// The internal local and remote media stream identifiers.
enum StreamID: String, Sendable {

    /// The local input stream identifier.
    case local = "stream-local"

    /// The remote result stream identifier.
    case remote = "stream-remote"
}
