import SwiftUI

/// Bespoke palette + type for Restlessleg - Leg Restlessness Log.
enum Theme {
    static let background = Color(hex: "#151220")
    static let primary = Color(hex: "#3A2E5E")
    static let secondary = Color(hex: "#7C6FA6")
    static let accent = Color(hex: "#E76F51")
    static let cardBackground = Color(hex: "#151220").opacity(0.6)

    static let titleFont = Font.custom("Avenir Next", size: 28).weight(.bold)
    static let headlineFont = Font.custom("Avenir Next", size: 18).weight(.semibold)
    static let bodyFont = Font.custom("Avenir Next", size: 16)
    static let captionFont = Font.custom("Avenir Next", size: 13)
}

extension Color {
    init(hex: String) {
        let hexSanitized = hex.trimmingCharacters(in: .whitespacesAndNewlines).replacingOccurrences(of: "#", with: "")
        var rgb: UInt64 = 0
        Scanner(string: hexSanitized).scanHexInt64(&rgb)
        let r = Double((rgb >> 16) & 0xFF) / 255.0
        let g = Double((rgb >> 8) & 0xFF) / 255.0
        let b = Double(rgb & 0xFF) / 255.0
        self.init(red: r, green: g, blue: b)
    }
}
