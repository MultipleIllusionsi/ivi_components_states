//
//  TileComponent.swift
//  ivi_components_states
//

import SwiftUI

struct TileComponent: View {
    let title: String
    let imageName: ImageResource
    var action: () -> Void = {}

    var body: some View {
        Button(action: action) {
            VStack {
                Image(imageName)
                    .font(.title2)
                    .opacity(0.56)
                    .frame(maxWidth: .infinity)
                    .padding(.top)
                    .padding(.bottom, 4)
                Text(title)
                    .font(IVISansTypography.font(.footnote, weight: .medium))
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: .infinity)
                    .padding(.horizontal)
                    .padding(.bottom)
            }
            .frame(maxWidth: .infinity)
            .background(PreviewDesignTokens.elevatedSurface, in: .rect(cornerRadius: PreviewDesignTokens.containerCornerRadius))
        }
        .buttonStyle(ComponentPressScalingButtonStyle())
        .accessibilityLabel(title)
    }
}

#Preview {
    TileComponent(title: "Драмы", imageName: .genreMelodrama)
        .frame(width: 115, height: 88)
        .padding()
        .background(PreviewDesignTokens.background)
}
