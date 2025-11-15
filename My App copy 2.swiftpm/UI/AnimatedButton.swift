import SwiftUI

struct AnimatedButton: View {
    let title: String
    let systemImage: String?
    let action: () -> Void
    @State private var pressed = false
    
    var body: some View {
        Button(action: {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                pressed = true
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.08) {
                withAnimation(.spring()) { pressed = false }
                action()
            }
        }) {
            HStack {
                if let image = systemImage {
                    Image(systemName: image)
                        .font(.headline)
                }
                Text(title)
                    .font(.mlBody(16))
                    .bold()
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(
                LinearGradient(gradient: Gradient(colors: [Color.mlSoftBlue, Color.mlSoftGreen]), startPoint: .leading, endPoint: .trailing)
            )
            .foregroundColor(.white)
            .cornerRadius(14)
            .scaleEffect(pressed ? 0.96 : 1.0)
            .shadow(color: Color.mlSoftBlue.opacity(0.2), radius: pressed ? 6 : 12, x: 0, y: pressed ? 4 : 8)
        }
    }
}
