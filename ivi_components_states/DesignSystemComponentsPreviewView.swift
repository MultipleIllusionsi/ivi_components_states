//
//  DesignSystemComponentsPreviewView.swift
//  ivi_components_states
//

import SwiftUI

struct DesignSystemComponentsPreviewView: View {
    @State private var segmentSelection = 0

    private let segmentTitles = ["Всё", "Сериалы", "Фильмы", "Мелодрамы"]
    private let posterCatalogNames = ["poster_01", "poster_02", "poster_03"]

    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 64) {
                ComponentPreviewSection(title: "Button") {
                    VStack {
                        ButtonRedComponent(title: "Показать результаты")
                        ButtonBlueComponent(title: "Сбросить фильтры")
                    }
                }

                ComponentPreviewSection(title: "Tile") {
                    HStack {
                        TileComponent(title: "Драмы", imageName: .genreComedy)
                            .frame(maxWidth: .infinity)
                        TileComponent(title: "Мелодрамы", imageName: .genreMelodrama)
                            .frame(maxWidth: .infinity)
                        TileComponent(title: "Детективы", imageName: .genreDetective)
                            .frame(maxWidth: .infinity)
                    }
                }

                ComponentPreviewSection(title: "Poster") {
                    HStack {
                        ForEach(posterCatalogNames, id: \.self) { name in
                            PosterComponent(resourceName: name)
                                .frame(maxWidth: .infinity)
                        }
                    }
                }

                ComponentPreviewSection(title: "Brick tile") {
                    BrickTileComponent(title: "Все подписки", subtitle: "Есть активные")
                }

                ComponentPreviewSection(title: "Account plank") {
                    AccountPlankComponent(
                        profileName: "Ира",
                        ageRatingDescription: "может смотреть 0+, 6+, 12+"
                    )
                }

                ComponentPreviewSection(title: "Segment control") {
                    SegmentControlComponent(titles: segmentTitles, selectionIndex: $segmentSelection)
                }

                ComponentPreviewSection(title: "Control button") {
                    HStack {
                        Spacer(minLength: 0)
                        ControlButtonComponent()
                        Spacer(minLength: 0)
                    }
                }
            }
            .padding(.horizontal, PreviewDesignTokens.horizontalInset)
            .padding(.vertical)
        }
        .scrollIndicators(.hidden)
        .background(PreviewDesignTokens.background)
    }
}

#Preview {
    NavigationStack {
        DesignSystemComponentsPreviewView()
    }
}
