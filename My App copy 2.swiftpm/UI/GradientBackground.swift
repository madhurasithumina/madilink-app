import SwiftUI

struct GradientBackground<Content: View>: View {
    let content: () -> Content
    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [Color.mlLightBlue, Color.mlSoftBlue.opacity(0.9)]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            .blur(radius: 8)
            .opacity(0.95)
            
            // subtle overlay for depth (adapts to dark mode)
            Color("BackgroundOverlay")
                .opacity(ColorScheme.current == .dark ? 0.12 : 0.04)
            
            content()
        }
    }
}

// small helper to get current color scheme (works in most contexts)
extension ColorScheme {
    static var current: ColorScheme {
        var scheme: ColorScheme = .light
#if os(iOS)
        if UITraitCollection.current.userInterfaceStyle == .dark { scheme = .dark }
#endif
        return scheme
    }
}
