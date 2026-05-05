//
//  ComponentPreviewSection.swift
//  ivi_components_states
//

import SwiftUI

struct ComponentPreviewSection<Content: View>: View {
    let title: String
    @ViewBuilder var content: () -> Content

    var body: some View {
        VStack(alignment: .leading) {
            Text(title)
                .font(IVISansTypography.font(.caption, weight: .medium))
                .foregroundStyle(PreviewDesignTokens.sectionHeader)
                .textCase(.uppercase)
                .padding(.bottom, 12)
            
            content()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
