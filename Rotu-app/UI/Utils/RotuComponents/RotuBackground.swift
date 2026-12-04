import SwiftUI




enum RotuBackgroundUseCases {
    case appBackground, cardBackground, defaultUseCase
}

struct RotuBackground: View {
    var useCase: RotuBackgroundUseCases = .defaultUseCase
    var color: Color = AppColors.nightNavy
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
    func rotuBackground(_ useCase: RotuBackgroundUseCases = .defaultUseCase,color: Color = AppColors.nightNavy,) -> some View {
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
        .rotuBackground(.appBackground, color: AppColors.nightNavy)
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
        RotuBackground(useCase: .cardBackground,color: AppColors.rotuPeach)
            .frame(width: 200, height: 120)
            .clipShape(RoundedRectangle(cornerRadius: 20))
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .rotuBackground(.appBackground, color: AppColors.nightNavy)
}
