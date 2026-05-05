//
//  AccountPlankComponent.swift
//  ivi_components_states
//

import SwiftUI

struct AccountPlankComponent: View {
    let profileName: String
    let ageRatingDescription: String
    var action: () -> Void = {}

    var body: some View {
        Button(action: action) {
            HStack {
                Image(.avatar)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 44, height: 44)
                    .clipShape(RoundedRectangle(cornerRadius: 12))

                VStack(alignment: .leading) {
                    Text(profileName)
                        .font(IVISansTypography.font(.body, weight: .bold))
                        .foregroundStyle(.white)
                    Text(ageRatingDescription)
                        .font(IVISansTypography.font(.footnote))
                        .foregroundStyle(PreviewDesignTokens.secondaryLabel)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                Image(systemName: "chevron.right")
                    .font(.system(.body))
                    .foregroundStyle(PreviewDesignTokens.secondaryLabel)
            }
            .padding(.vertical)
        }
        .buttonStyle(ComponentPressScalingButtonStyle())
        .accessibilityLabel("\(profileName), \(ageRatingDescription)")
    }
}

#Preview {
    AccountPlankComponent(profileName: "Ира", ageRatingDescription: "может смотреть 0+, 6+, 12+")
        .padding()
        .background(PreviewDesignTokens.background)
}
