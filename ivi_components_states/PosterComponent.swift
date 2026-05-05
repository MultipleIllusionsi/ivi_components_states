//
//  PosterComponent.swift
//  ivi_components_states
//

import SwiftUI

struct PosterComponent: View {
    let resourceName: String
    var action: () -> Void = {}

    var body: some View {
        Button(action: action) {
            Image(resourceName)
                .resizable()
                .aspectRatio(114.67 / 176.06, contentMode: .fit)
                .clipShape(.rect(cornerRadius: PreviewDesignTokens.containerCornerRadius))
        }
        .buttonStyle(ComponentPressScalingButtonStyle())
        .accessibilityLabel(resourceName)
    }
}

#Preview {
    HStack {
        ForEach(["poster_01", "poster_02", "poster_03"], id: \.self) { name in
            PosterComponent(resourceName: name)
        }
    }
    .padding()
    .background(PreviewDesignTokens.background)
}
