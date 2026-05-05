//
//  BrickTileComponent.swift
//  ivi_components_states
//

import SwiftUI

struct BrickTileComponent: View {
    let title: String
    let subtitle: String
    var action: () -> Void = {}

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading) {
                Image(.quality)
                    .font(.title2)
                    .foregroundStyle(.white)
                Spacer(minLength: 0)
                VStack(alignment: .leading) {
                    Text(title)
                        .font(IVISansTypography.font(.body, weight: .bold))
                        .foregroundStyle(.white)
                    Text(subtitle)
                        .font(IVISansTypography.font(.footnote))
                        .foregroundStyle(PreviewDesignTokens.secondaryLabel)
                }
            }
            .padding()
            .frame(maxWidth: .infinity, minHeight: 138, alignment: .leading)
            .background(PreviewDesignTokens.elevatedSurface, in: .rect(cornerRadius: PreviewDesignTokens.containerCornerRadius))
        }
        .buttonStyle(ComponentPressScalingButtonStyle())
        .accessibilityLabel("\(title), \(subtitle)")
    }
}

#Preview {
    BrickTileComponent(title: "Все подписки", subtitle: "Есть активные")
        .padding()
        .background(PreviewDesignTokens.background)
}
