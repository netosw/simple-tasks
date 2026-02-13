import SwiftUI

struct BackgroundView: View {
    @State private var animate = false
    
    var body: some View {
        ZStack {
            Color(red: 235/255, green: 240/255, blue: 255/255) // Off-white/light blue base
                .ignoresSafeArea()
            
            // Blob 1 - Blue
            Circle()
                .fill(Color.blue.opacity(0.4))
                .frame(width: 300, height: 300)
                .blur(radius: 60)
                .offset(x: animate ? -100 : 100, y: animate ? -50 : 100)
                .animation(.easeInOut(duration: 4).repeatForever(autoreverses: true), value: animate)
            
            // Blob 2 - Purple
            Circle()
                .fill(Color.purple.opacity(0.4))
                .frame(width: 350, height: 350)
                .blur(radius: 60)
                .offset(x: animate ? 150 : -50, y: animate ? 100 : -100)
                .animation(.easeInOut(duration: 5).repeatForever(autoreverses: true), value: animate)
            
            // Blob 3 - Cyan
            Circle()
                .fill(Color.cyan.opacity(0.4))
                .frame(width: 250, height: 250)
                .blur(radius: 60)
                .offset(x: animate ? -50 : 100, y: animate ? 150 : -150)
                .animation(.easeInOut(duration: 6).repeatForever(autoreverses: true), value: animate)
        }
        .onAppear {
            animate.toggle()
        }
    }
}
