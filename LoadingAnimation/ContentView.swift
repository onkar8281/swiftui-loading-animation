import SwiftUI

struct ContentView: View {
    
    @State private var isAnimating = false
    
    var body: some View {
        HStack(spacing: 12) {
            
            Circle()
                .fill(Color.red)
                .frame(width: 15, height: 15)
                .scaleEffect(isAnimating ? 1.2 : 0.5)
                .animation(.easeInOut(duration: 0.6).repeatForever().delay(0), value: isAnimating)
            
            Circle()
                .fill(Color.blue)
                .frame(width: 15, height: 15)
                .scaleEffect(isAnimating ? 1.2 : 0.5)
                .animation(.easeInOut(duration: 0.6).repeatForever().delay(0.2), value: isAnimating)
            
            Circle()
                .fill(Color.green)
                .frame(width: 15, height: 15)
                .scaleEffect(isAnimating ? 1.2 : 0.5)
                .animation(.easeInOut(duration: 0.6).repeatForever().delay(0.4), value: isAnimating)
        }
        .onAppear {
            isAnimating = true
        }
    }
}

#Preview {
    ContentView()
}
