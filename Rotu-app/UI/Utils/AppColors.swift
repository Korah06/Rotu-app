//
//  AppColors.swift
//  Rotu-app
//
//  Created by Mario Espasa Planells on 04/12/2026.
//

import SwiftUI

/// Paleta de QP? sacada de Rotu (imagen estándar).
/// Uso: AppColors.rotuOrange
enum AppColors {
    // MARK: - Rotu (marca)
    static let rotuOrange     = Color(hex: 0xF25113)
    static let rotuOrangeDark = Color(hex: 0xEB4915)
    static let rotuPeach      = Color(hex: 0xF9C288)
    static let rotuCream      = Color(hex: 0xFBE6C9)
    static let rotuCocoa      = Color(hex: 0x37190D)
    static let rotuChestnut   = Color(hex: 0x662710)
    static let rotuCaramel    = Color(hex: 0xD57B4F)
    static let rotuTongue     = Color(hex: 0xF57F5B)

    // MARK: - Noche (fondos)
    static let nightNavy      = Color(hex: 0x0B2B5C)
    static let nightNavyDeep  = Color(hex: 0x052351)
    static let nightBlue      = Color(hex: 0x1866BD)
    static let mistBlue       = Color(hex: 0x92ABCE)

    // MARK: - Acentos
    static let starYellow     = Color(hex: 0xFCB728)
    static let starWhite      = Color(hex: 0xF9F2E7)
    static let leafGreen      = Color(hex: 0x137836)
    static let leafGreenDark  = Color(hex: 0x084F2E)

    // MARK: - Tierra
    static let groundBrown    = Color(hex: 0x894524)
    static let groundSand     = Color(hex: 0xEDC3AF)
}

// MARK: - Helper para crear colores desde hex
extension Color {
    init(hex: UInt32, opacity: Double = 1) {
        self.init(
            .sRGB,
            red:   Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue:  Double(hex & 0xFF) / 255,
            opacity: opacity
        )
    }
}
