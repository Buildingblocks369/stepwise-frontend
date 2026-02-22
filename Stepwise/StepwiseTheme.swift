import SwiftUI

enum StepwiseTheme {
    // MARK: - Colors
    static let backgroundTeal = Color(red: 224/255, green: 242/255, blue: 241/255)  // #E0F2F1
    static let textNavy = Color(red: 27/255, green: 38/255, blue: 59/255)           // #1B263B
    static let mutedGreen = Color(red: 107/255, green: 144/255, blue: 128/255)      // #6B9080 muted sage

    // MARK: - Fonts
    static func title(_ size: Font.TextStyle = .title2) -> Font {
        .system(size, design: .rounded)
    }

    static func body(_ size: Font.TextStyle = .body) -> Font {
        .system(size, design: .rounded)
    }

    static func caption(_ size: Font.TextStyle = .caption) -> Font {
        .system(size, design: .rounded)
    }
}
