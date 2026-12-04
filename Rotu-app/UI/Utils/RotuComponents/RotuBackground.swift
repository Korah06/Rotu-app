import SwiftUI


extension Color {
    /// Azul noche del fondo de Rotu (#072758)
    static let rotuNight = Color(red: 7 / 255, green: 39 / 255, blue: 88 / 255)
}

enum RotuBackgroundUseCases {
    case appBackground, cardBackground, defaultUseCase
}

struct RotuBackground: View {
    var useCase: RotuBackgroundUseCases = .defaultUseCase
    var color: Color = .rotuNight
    var textureScale: CGFloat = 1.0

    private var intensity: CGFloat {
        switch useCase {
        case .appBackground:
            0.6
        case .cardBackground:
            0.5
        case .defaultUseCase:
            1.0
        }
    }

    var body: some View {
        Rectangle()
            .fill(color)
            .colorEffect(
                ShaderLibrary.rotuCrayon(
                    .float(textureScale),
                    .float(intensity)
                )
            )
    }
}

// MARK: - Hint to use it as a background

extension View {
    func rotuBackground(_ useCase: RotuBackgroundUseCases = .defaultUseCase,color: Color = .rotuNight,) -> some View {
        background {
            RotuBackground(useCase :useCase, color: color)
                .ignoresSafeArea()
        }
    }
}

// MARK: - Previews

#Preview("Por defecto") {
    Text("Hola, soy Rotu")
        .font(.title.bold())
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .rotuBackground(.appBackground, color: .rotuNight)
}

#Preview("Color personalizado") {
    Text("Otro color")
        .font(.title.bold())
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .rotuBackground(.defaultUseCase,color: .purple)
}

#Preview("Como tarjeta") {
    VStack{
        RotuBackground(useCase: .cardBackground,color: .orange)
            .frame(width: 200, height: 120)
            .clipShape(RoundedRectangle(cornerRadius: 20))
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .rotuBackground(.appBackground, color: .rotuNight)

}
