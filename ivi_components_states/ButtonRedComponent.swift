//
//  ButtonRedComponent.swift
//  ivi_components_states
//

import SwiftUI

struct ButtonRedComponent: View {
    let title: String
    var action: () -> Void = {}

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(IVISansTypography.font(.body, weight: .medium))
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 48)
                .background(PreviewDesignTokens.primaryAccent, in: .rect(cornerRadius: PreviewDesignTokens.containerCornerRadius))
        }
        .buttonStyle(ComponentPressScalingButtonStyle())
    }
}

#Preview {
    ButtonRedComponent(title: "Показать результаты")
        .padding()
        .background(PreviewDesignTokens.background)
}
