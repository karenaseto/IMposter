import SwiftUI

struct GameView: View {
    @EnvironmentObject var gameState: GameState

    @State private var goToResults = false

    var body: some View {
        ZStack {
            Theme.bg
                .ignoresSafeArea()

            VStack(spacing: 24) {
                Text("Discuss and Guess")
                    .font(.title)
                    .foregroundColor(Theme.text)

                Button("End Round") {
                    goToResults = true
                }
                .font(.headline)
                .padding()
                .frame(maxWidth: .infinity)
                .background(Theme.accent)
                .foregroundColor(.white)
                .cornerRadius(12)
            }
            .padding()
        }
        .navigationBarBackButtonHidden(true)
        .navigationDestination(isPresented: $goToResults) {
            ResultsView()
                .environmentObject(gameState)   // 🔑 THIS WAS MISSING
        }
    }
}
