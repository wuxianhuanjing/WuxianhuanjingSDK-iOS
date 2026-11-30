//
//  ErrorMessageFormatter.swift
//  WuxianhuanjingSDK
//
//  Copyright (c) 2026 深圳市无限幻境科技有限公司
//

import Foundation

/// Formats errors for logs and diagnostic displays.
enum ErrorMessageFormatter {

    /// Formats an error with its diagnostic code.
    ///
    /// - Parameter error: The error to format.
    ///
    /// - Returns: A readable error description.
    static func format(
        _ error: any Error
    ) -> String {
        if let huanjingError = error as? HuanjingError {
            let apiCode =
                huanjingError.apiCode.map {
                    "，业务码 \($0)"
                } ?? ""
            let httpStatus =
                huanjingError.httpStatus.map {
                    "，HTTP \($0)"
                } ?? ""

            return "\(huanjingError.message)（\(huanjingError.code.rawValue)\(apiCode)\(httpStatus)）"
        }

        let platformError = error as NSError
        let message = platformError.localizedDescription
            .trimmingCharacters(in: .whitespacesAndNewlines)

        if !message.isEmpty {
            return "\(message)（平台错误码：\(platformError.code)）"
        }

        return "平台请求失败（平台错误码：\(platformError.code)）"
    }
}
