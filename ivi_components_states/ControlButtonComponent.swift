//
//  ControlButtonComponent.swift
//  ivi_components_states
//

import SwiftUI

struct ControlButtonComponent: View {
    var body: some View {
        HStack {
            Button {
            } label: {
                Image("thumbDownSolid")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 32, height: 32)
                    .foregroundStyle(.white)
                    .frame(width: 100, height: 56)
                    .background(PreviewDesignTokens.elevatedSurface, in: .capsule)
            }
            .buttonStyle(ComponentPressScalingButtonStyle())
            .accessibilityLabel("Не нравится")

            Button {
            } label: {
                Image("thumbUpSolid")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 32, height: 32)
                    .foregroundStyle(.white)
                    .frame(width: 100, height: 56)
                    .background(PreviewDesignTokens.positiveAccent, in: .capsule)
            }
            .buttonStyle(ComponentPressScalingButtonStyle())
            .accessibilityLabel("Нравится")
        }
    }
}

#Preview {
    ControlButtonComponent()
        .padding()
        .background(PreviewDesignTokens.background)
}
