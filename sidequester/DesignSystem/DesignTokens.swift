import SwiftUI

enum DS {
    enum Palette {
        static let midnight = Color(hex: 0x0E0B1F)
        static let midnightDeep = Color(hex: 0x06040F)
        static let aura = Color(hex: 0x7C5CFF)
        static let auraSoft = Color(hex: 0xB8A8FF)
        static let gold = Color(hex: 0xF5C451)
        static let success = Color(hex: 0x3DDC97)
        static let danger = Color(hex: 0xFF6B6B)
        static let parchment = Color(hex: 0xF6F1E3)
        static let mist = Color(hex: 0x1B1733)
        static let textPrimary = Color(hex: 0xF8F5FF)
        static let textSecondary = Color(hex: 0xB0A8C9)
        static let stroke = Color.white.opacity(0.08)
    }

    enum Spacing {
        static let xs: CGFloat = 4
        static let s: CGFloat = 8
        static let m: CGFloat = 12
        static let l: CGFloat = 16
        static let xl: CGFloat = 24
        static let xxl: CGFloat = 32
        static let xxxl: CGFloat = 48
    }

    enum Radius {
        static let card: CGFloat = 18
        static let sheet: CGFloat = 24
        static let pill: CGFloat = 999
        static let chip: CGFloat = 12
    }

    enum FontSize {
        static let display: CGFloat = 34
        static let title: CGFloat = 24
        static let headline: CGFloat = 18
        static let body: CGFloat = 16
        static let caption: CGFloat = 13
    }
}

extension Color {
    init(hex: UInt32, alpha: Double = 1.0) {
        let r = Double((hex >> 16) & 0xFF) / 255.0
        let g = Double((hex >> 8) & 0xFF) / 255.0
        let b = Double(hex & 0xFF) / 255.0
        self.init(.sRGB, red: r, green: g, blue: b, opacity: alpha)
    }
}

extension Font {
    static func questDisplay() -> Font { .system(size: DS.FontSize.display, weight: .bold, design: .rounded) }
    static func questTitle() -> Font { .system(size: DS.FontSize.title, weight: .bold, design: .rounded) }
    static func questHeadline() -> Font { .system(size: DS.FontSize.headline, weight: .semibold, design: .rounded) }
    static func questBody() -> Font { .system(size: DS.FontSize.body, weight: .regular, design: .default) }
    static func questCaption() -> Font { .system(size: DS.FontSize.caption, weight: .medium, design: .rounded) }
    static func questNumber() -> Font { .system(size: 48, weight: .heavy, design: .rounded) }
}
