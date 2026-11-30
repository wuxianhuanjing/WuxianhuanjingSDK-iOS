//
//  RealtimeModel.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

import Foundation
import CoreGraphics

/// A realtime generation model supported by WuxianhuanjingSDK.
public enum RealtimeModel: String, CaseIterable, Sendable {

    /// The 1.1 realtime generation model.
    case standard = "1.1"

    /// The 1.1-Lite realtime generation model.
    case lite = "1.1-lite"

    /// The model's display name.
    public var displayName: String {
        switch self {
        case .standard: "1.1"
        case .lite: "1.1-Lite"
        }
    }

    /// The supported frame dimensions and recommended frame rates.
    ///
    /// Camera dimensions must match an entry exactly. Images and videos retain their media aspect
    /// ratio and use the closest generation canvas. An empty array allows variable canvas
    /// dimensions, resolved using pixel limits and alignment.
    public var supportedVideoFormats: [RealtimeVideoFormat] {
        let presets: [RealtimeCameraPreset]
        switch self {
        case .standard:
            presets = [
                .resolution1920x1080, .resolution1080x1920, .resolution1408x1408,
                .resolution1152x1536, .resolution1536x1152
            ]
        case .lite:
            presets = [
                .resolution704x1280, .resolution1280x704, .resolution960x960,
                .resolution1024x768, .resolution768x1024
            ]
        }
        return presets.map(videoFormat(for:))
    }

    /// The minimum local media and uplink area, in pixels; also limits variable generation canvases.
    public var minimumInputPixels: Int {
        200000
    }

    /// The maximum local media area, in pixels; also limits variable generation canvases.
    public var maximumInputPixels: Int {
        switch self {
        case .standard: 2_100_000
        case .lite: 960 * 960
        }
    }

    /// The dimension alignment, in pixels, used to resolve variable generation canvases.
    public var inputSizeAlignment: Int {
        32
    }

    /// The frame rate used for image and video output and the default camera format.
    public var defaultFrameRate: Int {
        30
    }

    /// The default camera capture format.
    public var defaultCameraVideoFormat: RealtimeVideoFormat {
        switch self {
        case .standard: videoFormat(for: .resolution1080x1920)
        case .lite: videoFormat(for: .resolution704x1280)
        }
    }

    private func videoFormat(for preset: RealtimeCameraPreset) -> RealtimeVideoFormat {
        let size = preset.size
        return RealtimeVideoFormat(
            width: Int(size.width),
            height: Int(size.height),
            fps: defaultFrameRate
        )
    }
}
