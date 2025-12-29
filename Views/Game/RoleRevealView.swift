import SwiftUI

struct RoleRevealView: View {
    @EnvironmentObject var gameState: GameState

    @State private var revealed = false
    @State private var goToGame = false

    var body: some View {
        ZStack {
            Theme.bg
                .ignoresSafeArea()

            VStack(spacing: 32) {

                if let player = currentPlayer {
                    Text("Pass to \(player.name)")
                        .foregroundColor(Theme.textSecondary)
                        .font(.headline)

                    if revealed {
                        Text(player.isImposter ? "YOU ARE THE IMPOSTER" : gameState.secretWord)
                            .font(.largeTitle)
                            .bold()
                            .foregroundColor(Theme.text)
                            .multilineTextAlignment(.center)
                            .padding()
                    }

                    Button(revealed ? "Next" : "Reveal") {
                        handleTap()
                    }
                    .font(.headline)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Theme.accent)
                    .foregroundColor(.white)
                    .cornerRadius(14)
                } else {
                    Text("Preparing game…")
                        .foregroundColor(Theme.textSecondary)
                }
            }
            .padding()
        }
        .navigationBarBackButtonHidden(true)
        .navigationDestination(isPresented: $goToGame) {
            GameView()
                .environmentObject(gameState)   // 🔑 THIS WAS MISSING
                .navigationBarBackButtonHidden(true)
        }
    }

    // MARK: - Helpers

    private var currentPlayer: Player? {
        guard gameState.players.indices.contains(gameState.currentPlayerIndex) else {
            return nil
        }
        return gameState.players[gameState.currentPlayerIndex]
    }

    private func handleTap() {
        if revealed {
            revealed = false
            gameState.currentPlayerIndex += 1

            if gameState.currentPlayerIndex >= gameState.players.count {
                goToGame = true
            }
        } else {
            revealed = true
        }
    }
}
