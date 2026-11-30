//
//  ImageManaging.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

import Foundation

/// An interface for image decoding.
protocol ImageManaging: Sendable {

    /// Decodes image data and applies its orientation.
    ///
    /// - Parameter data: Encoded image data, such as JPEG or PNG.
    ///
    /// - Returns: The orientation-corrected decoded image.
    ///
    /// - Throws: An error if data is empty, unsupported, or cannot be decoded.
    func decode(
        _ data: Data
    ) throws -> any DecodedImage
}
