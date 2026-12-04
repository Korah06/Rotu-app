//
//  HomeView.swift
//  Rotu-app
//
//  Created by Mario Espasa Planells on 04/12/2026.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        Text("Home")
        Button("Dibujar") {
            CrayonHaptics.shared.drawStar()
        }
    }
}

#Preview {
    NavigationStack {
        HomeView()
    }
}
