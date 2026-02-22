import SwiftUI

enum SpaceTheme {
    // MARK: - Colors

    static let deepSpace = Color(red: 0.04, green: 0.04, blue: 0.08)
    static let darkSurface = Color(red: 0.08, green: 0.08, blue: 0.14)
    static let midSurface = Color(red: 0.12, green: 0.12, blue: 0.20)

    static let engineOrange = Color(red: 1.0, green: 0.55, blue: 0.0)
    static let neonBlue = Color(red: 0.25, green: 0.60, blue: 1.0)
    static let skyBlue = Color(red: 0.40, green: 0.75, blue: 1.0)

    static let textPrimary = Color.white
    static let textSecondary = Color(white: 0.65)
    static let textTertiary = Color(white: 0.40)

    static let successGreen = Color(red: 0.2, green: 0.85, blue: 0.4)
    static let warningYellow = Color(red: 1.0, green: 0.85, blue: 0.0)
    static let errorRed = Color(red: 1.0, green: 0.3, blue: 0.3)

    // MARK: - Gradients

    static let cardGradient = LinearGradient(
        colors: [darkSurface, midSurface.opacity(0.6)],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static let orangeGlow = LinearGradient(
        colors: [engineOrange, engineOrange.opacity(0.6)],
        startPoint: .top,
        endPoint: .bottom
    )

    // MARK: - Typography

    static let countdownFont = Font.system(.largeTitle, design: .monospaced).weight(.bold)
    static let missionFont = Font.system(.title2, design: .default).weight(.semibold)
    static let detailFont = Font.system(.callout, design: .default)
    static let captionFont = Font.system(.caption, design: .default)

    // MARK: - Dimensions

    static let cornerRadius: CGFloat = 16
    static let cardPadding: CGFloat = 16
    static let cardSpacing: CGFloat = 12
}
