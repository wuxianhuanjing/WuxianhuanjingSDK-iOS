//
//  ImageManager+UIKit.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

#if canImport(UIKit)
import UIKit

extension ImageManager {

    /// Decodes an image with its display orientation applied.
    ///
    /// - Parameter image: The UIKit image to decode.
    ///
    /// - Returns: A decoded image ready to produce video frames.
    ///
    /// - Throws: An error if dimensions are invalid or image pixels cannot be created.
    func decode(
        _ image: UIImage
    ) throws -> any DecodedImage {
        if image.imageOrientation == .up, let cgImage = image.cgImage {
            return CoreGraphicsDecodedImage(image: cgImage)
        }

        let pixelSize = CGSize(
            width: (image.size.width * image.scale).rounded(),
            height: (image.size.height * image.scale).rounded()
        )
        guard pixelSize.width > 0, pixelSize.height > 0 else {
            throw HuanjingError(
                code: .invalidConfiguration,
                message: "UIKit image width and height must be greater than zero"
            )
        }

        let format = UIGraphicsImageRendererFormat()
        format.scale = 1
        format.opaque = false
        let normalizedImage = UIGraphicsImageRenderer(
            size: pixelSize,
            format: format
        ).image { _ in
            image.draw(
                in: CGRect(
                    origin: .zero,
                    size: pixelSize
                )
            )
        }
        guard let cgImage = normalizedImage.cgImage else {
            throw HuanjingError(
                code: .mediaError,
                message: "Failed to decode the UIKit image"
            )
        }

        return CoreGraphicsDecodedImage(image: cgImage)
    }
}
#endif
