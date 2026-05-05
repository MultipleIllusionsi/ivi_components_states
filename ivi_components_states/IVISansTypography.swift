//
//  IVISansTypography.swift
//  ivi_components_states
//

import SwiftUI
import UIKit

/// IVI Sans Base from `CustomFont/`. PostScript names come from the font files.
enum IVISansTypography {
    enum Weight {
        case regular
        case medium
        case bold

        var postScriptName: String {
            switch self {
            case .regular: "IVISansBase-Rg"
            case .medium: "IVISansBase-Md"
            case .bold: "IVISansBase-Bold"
            }
        }
    }

    /// Uses UIKit only to resolve the preferred point size for Dynamic Type.
    static func font(_ textStyle: Font.TextStyle, weight: Weight = .regular) -> Font {
        let size = UIFont.preferredFont(forTextStyle: textStyle.uiKitTextStyle).pointSize
        return Font.custom(weight.postScriptName, size: size, relativeTo: textStyle)
    }
}

extension Font.TextStyle {
    fileprivate var uiKitTextStyle: UIFont.TextStyle {
        switch self {
        case .largeTitle: .largeTitle
        case .title: .title1
        case .title2: .title2
        case .title3: .title3
        case .headline: .headline
        case .body: .body
        case .callout: .callout
        case .subheadline: .subheadline
        case .footnote: .footnote
        case .caption: .caption1
        case .caption2: .caption2
        @unknown default: .body
        }
    }
}
