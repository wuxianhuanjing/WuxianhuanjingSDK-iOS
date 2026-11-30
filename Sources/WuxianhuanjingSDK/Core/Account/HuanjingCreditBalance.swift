//
//  HuanjingCreditBalance.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

/// The server-reported credit balance for the account owning the client's API key.
public struct HuanjingCreditBalance: Equatable, Sendable {

    /// Remaining credits as a finite, nonnegative value, including fractional credits.
    public let currentBalance: Double

    /// Creates a balance after the API payload has been validated.
    init(
        currentBalance: Double
    ) {
        self.currentBalance = currentBalance
    }
}
