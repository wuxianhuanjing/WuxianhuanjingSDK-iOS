//
//  PermissionManaging.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

/// An interface for SDK media permissions.
protocol PermissionManaging: Sendable {

    /// Requests camera access if necessary and verifies authorization.
    ///
    /// - Throws: A camera permission error if access is denied, restricted, or not granted.
    func ensureCameraPermission() async throws

    /// Requests microphone access if necessary and verifies authorization.
    ///
    /// - Throws: A microphone permission error if access is denied, restricted, or not granted.
    func ensureMicrophonePermission() async throws
}
