//
//  DownloadedFile.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

import Foundation

/// The result of a completed file download.
struct DownloadedFile: Equatable, Sendable {

    /// The downloaded local file URL.
    let fileURL: URL

    /// The downloaded byte count.
    let byteCount: Int64
}
