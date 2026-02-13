import SwiftUI

struct LockView: View {
    var authenticateAction: () -> Void
    
    var body: some View {
        ZStack {
            BackgroundView() // Reuse our nice background
            
            VStack(spacing: 30) {
                Image(systemName: "lock.circle.fill")
                    .font(.system(size: 80))
                    .foregroundStyle(.primary)
                
                Text("Simple Tasks Locked")
                    .font(.title2)
                    .fontWeight(.semibold)
                
                Button(action: authenticateAction) {
                    Label("Unlock", systemImage: "faceid")
                        .font(.headline)
                        .foregroundStyle(.background)
                        .padding()
                        .frame(maxWidth: 200)
                        .background(.primary)
                        .cornerRadius(15)
                }
            }
            .padding()
            .glass() // Reuse glass modifier
            .padding()
        }
        .ignoresSafeArea()
    }
}

#Preview {
    LockView(authenticateAction: {})
}
