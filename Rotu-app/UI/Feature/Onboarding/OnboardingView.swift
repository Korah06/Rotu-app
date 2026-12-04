//
//  OnboardingView.swift
//  Rotu-app
//
//  Created by Mario Espasa Planells on 04/12/2026.
//

import SwiftUI

struct OnboardingView: View {
    let onFinish: () -> Void

    var body: some View {
        VStack(spacing: 24) {
            Text("Onboarding")

            Button("Empezar") {
                onFinish()
            }
        }
    }
}

#Preview {
    OnboardingView(onFinish: {})
}
