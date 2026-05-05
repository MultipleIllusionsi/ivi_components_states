//
//  ButtonBlueComponent.swift
//  ivi_components_states
//

import SwiftUI

struct ButtonBlueComponent: View {
    let title: String
    var action: () -> Void = {}

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(IVISansTypography.font(.body, weight: .medium))
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 48)
                .background(PreviewDesignTokens.elevatedSurface, in: .rect(cornerRadius: PreviewDesignTokens.containerCornerRadius))
        }
        .buttonStyle(ComponentPressScalingButtonStyle())
    }
}

#Preview {
    ButtonBlueComponent(title: "Сбросить фильтры")
        .padding()
        .background(PreviewDesignTokens.background)
}
