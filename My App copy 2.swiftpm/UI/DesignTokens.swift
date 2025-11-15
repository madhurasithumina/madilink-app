import SwiftUI

// MARK: - Colors & Font Helpers
extension Color {
    static let mlLightBlue = Color(hex: "DFF6FF")
    static let mlSoftBlue  = Color(hex: "4DA6FF")
    static let mlSoftGreen = Color(hex: "B7EFC5")
    static let mlCardBG     = Color(.systemBackground) // adaptive
}

// Hex init (works in Playgrounds/Xcode)
extension Color {
    init(hex: String, alpha: Double = 1) {
        var hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        if hex.count == 3 {
            let r = hex[hex.startIndex]
            let g = hex[hex.index(hex.startIndex, offsetBy: 1)]
            let b = hex[hex.index(hex.startIndex, offsetBy: 2)]
            hex = "\(r)\(r)\(g)\(g)\(b)\(b)"
        }
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let r = Double((int >> 16) & 0xFF) / 255
        let g = Double((int >> 8) & 0xFF) / 255
        let b = Double(int & 0xFF) / 255
        self.init(.sRGB, red: r, green: g, blue: b, opacity: alpha)
    }
}

extension Font {
    // SF Rounded look
    static func mlTitle(_ size: CGFloat = 24) -> Font {
        .system(size: size, weight: .semibold, design: .rounded)
    }
    static func mlBody(_ size: CGFloat = 16) -> Font {
        .system(size: size, weight: .regular, design: .rounded)
    }
}
