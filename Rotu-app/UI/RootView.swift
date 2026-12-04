//
//  RootView.swift
//  Rotu-app
//
//  Created by Mario Espasa Planells on 04/12/2026.
//

import SwiftUI

struct RootView: View {
    @State private var router = Router()

    var body: some View {
        TabView(selection: $router.selectedTab) {
            Tab(value: .home) {
                tabContent {
                    HomeView()
                }
            } label: {
                Image("rotu-starx1")
                    .renderingMode(.template)
                        .accessibilityLabel("Home")
            }

            Tab(value: .home) {
                tabContent {
                    HomeView()
                }
            } label: {
                Image(systemName: "chart.bar")
                    .accessibilityLabel("Home")
            }
        }
        .tint(AppColors.starYellow)
        .environment(router)
    }

    /// Wraps each tab in its own NavigationStack with the Rotu background
    private func tabContent<Content: View>(@ViewBuilder _ content: () -> Content) -> some View {
        NavigationStack {
            content()
                .containerBackground(for: .navigation) {
                    RotuBackground(useCase: .appBackground)
                }
        }
    }
}

#Preview {
    RootView()
}
