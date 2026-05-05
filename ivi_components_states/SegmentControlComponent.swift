//
//  SegmentControlComponent.swift
//  ivi_components_states
//

import SwiftUI

struct SegmentControlComponent: View {
    let titles: [String]
    @Binding var selectionIndex: Int

    var body: some View {
        ScrollView(.horizontal) {
            ScrollViewReader { proxy in
                HStack {
                    ForEach(titles.indices, id: \.self) { index in
                        let isSelected = index == selectionIndex
                        Button {
                            selectionIndex = index
                        } label: {
                            Text(titles[index])
                                .font(IVISansTypography.font(.body, weight: .medium))
                                .foregroundStyle(isSelected ? Color.white : PreviewDesignTokens.secondaryLabel)
                                .padding(.horizontal)
                                .frame(height: 40)
                                .background(
                                    isSelected ? PreviewDesignTokens.segmentSelected : PreviewDesignTokens.elevatedSurface,
                                    in: .rect(cornerRadius: PreviewDesignTokens.simpleTileCornerRadius)
                                )
                        }
                        .buttonStyle(ComponentPressScalingButtonStyle())
                        .id(index)
                    }
                }
                .onChange(of: selectionIndex) { _, newValue in
                    withAnimation(.easeInOut(duration: 0.2)) {
                        proxy.scrollTo(newValue, anchor: .center)
                    }
                }
            }
        }
        .scrollIndicators(.hidden)
        .scrollClipDisabled()
    }
}

#Preview {
    struct PreviewHost: View {
        @State private var index = 0
        var body: some View {
            SegmentControlComponent(
                titles: ["Всё", "Сериалы", "Фильмы", "Мелодрамы"],
                selectionIndex: $index
            )
            .padding()
            .background(PreviewDesignTokens.background)
        }
    }
    return PreviewHost()
}
