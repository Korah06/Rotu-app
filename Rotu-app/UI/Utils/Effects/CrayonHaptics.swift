//
//  CrayonHaptics.swift
//  Rotu-app
//
//  Created by Mario Espasa Planells on 04/12/2026.
//


import CoreHaptics

/// Hace vibrar el móvil como si dibujaras 3 rayitas con un crayón.
final class CrayonHaptics {

    static let shared = CrayonHaptics()

    private var engine: CHHapticEngine?

    private init() {
        // Si el dispositivo no tiene vibración avanzada (simulador, iPad...), no hacemos nada
        guard CHHapticEngine.capabilitiesForHardware().supportsHaptics else { return }

        engine = try? CHHapticEngine()

        // Si iOS para el motor de vibración (app en segundo plano, etc.), lo volvemos a arrancar
        engine?.resetHandler = { [weak self] in
            try? self?.engine?.start()
        }

        try? engine?.start()
    }

    /// Llama a esto para notar las 3 rayitas
    func drawStar() {
        guard let engine else { return }

        do {
            let patron = try CHHapticPattern(events: eventos(), parameters: [])
            let player = try engine.makePlayer(with: patron)
            try engine.start()
            try player.start(atTime: CHHapticTimeImmediate)
        } catch {
            print("Error al vibrar: \(error)")
        }
    }

    // MARK: - Ajustes (toca estos números para cambiar la sensación)

    private let duracionRayita = 0.18   // lo que dura cada rayita (segundos)
    private let pausa = 0.10            // descanso entre rayitas (segundos)
    private let grano = 0.018           // cada cuánto "rasca" el crayón (más bajo = más fino)

    // MARK: - Construcción de la vibración

    private func eventos() -> [CHHapticEvent] {
        var eventos: [CHHapticEvent] = []

        for numero in 0..<3 {
            let inicio = Double(numero) * (duracionRayita + pausa)

            // 1. Fondo suave: el roce del crayón contra el papel
            eventos.append(CHHapticEvent(
                eventType: .hapticContinuous,
                parameters: [
                    CHHapticEventParameter(parameterID: .hapticIntensity, value: 0.35),
                    CHHapticEventParameter(parameterID: .hapticSharpness, value: 0.2)
                ],
                relativeTime: inicio,
                duration: duracionRayita
            ))

            // 2. Granitos: pequeños rasques irregulares (la textura del crayón)
            var t = inicio
            while t < inicio + duracionRayita {
                // Al final de la rayita se apoya menos (como cuando levantas el crayón)
                let progreso = (t - inicio) / duracionRayita
                let fuerza = Float(1.0 - progreso * 0.5)

                eventos.append(CHHapticEvent(
                    eventType: .hapticTransient,
                    parameters: [
                        CHHapticEventParameter(parameterID: .hapticIntensity,
                                               value: Float.random(in: 0.3...0.6) * fuerza),
                        CHHapticEventParameter(parameterID: .hapticSharpness,
                                               value: Float.random(in: 0.4...0.7))
                    ],
                    relativeTime: t
                ))

                // Un poco de desorden para que no suene a máquina
                t += grano + Double.random(in: -0.005...0.005)
            }
        }

        return eventos
    }
}
