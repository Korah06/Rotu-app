import SwiftUI

struct ContentView: View {
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false

    var body: some View {
        if hasCompletedOnboarding {
            RootView()
        } else {
            OnboardingView {
                hasCompletedOnboarding = true
            }
            .rotuBackground(.appBackground, color: AppColors.nightNavy)
        }
    }
}

#Preview {
    ContentView()
}
