import SwiftUI

struct CardView<Content: View>: View {
    var content: () -> Content
    var cornerRadius: CGFloat = 18
    var body: some View {
        content()
            .padding()
            .background(VisualEffectBlur(blurStyle: .systemUltraThinMaterial))
            .cornerRadius(cornerRadius)
            .shadow(color: Color.black.opacity(0.08), radius: 12, x: 0, y: 8)
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .stroke(Color.white.opacity(0.04), lineWidth: 0.5)
            )
    }
}

// VisualEffectBlur wrapper (iOS: UIBlurEffect)
#if canImport(UIKit)
import UIKit
import SwiftUI

struct VisualEffectBlur: UIViewRepresentable {
    let blurStyle: UIBlurEffect.Style
    
    init(blurStyle: UIBlurEffect.Style = .systemMaterial) {
        self.blurStyle = blurStyle
    }
    
    func makeUIView(context: Context) -> UIVisualEffectView {
        UIVisualEffectView(effect: UIBlurEffect(style: blurStyle))
    }
    
    func updateUIView(_ uiView: UIVisualEffectView, context: Context) {}
}
#else
struct VisualEffectBlur: View {
    var body: some View { Color(.systemBackground) }
}
#endif
