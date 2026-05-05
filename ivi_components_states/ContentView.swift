//
//  ContentView.swift
//  ivi_components_states
//
//  Created by Сергей Захаров on 06.05.2026.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            DesignSystemComponentsPreviewView()
                .toolbar(.hidden, for: .navigationBar)
        }
        .font(IVISansTypography.font(.body))
    }
}

#Preview {
    ContentView()
}
