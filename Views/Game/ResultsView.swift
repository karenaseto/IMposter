import SwiftUI

struct ResultsView: View {
    @EnvironmentObject var gameState: GameState

    @State private var goToReveal = false
    @State private var goToHome = false

    var body: some View {
        ZStack {
            Theme.bg
                .ignoresSafeArea()

            VStack(spacing: 24) {
                Text("Results")
                    .font(.title)
                    .bold()
                    .foregroundColor(Theme.text)

                VStack(spacing: 8) {
                    ForEach(gameState.players) { player in
                        if player.isImposter {
                            Text("\(player.name) was an Imposter")
                                .foregroundColor(Theme.text)
                                .bold()
                        }
                    }
                }

                Text("Word: \(gameState.secretWord)")
                    .foregroundColor(Theme.textSecondary)

                Spacer()

                Button("Play Again") {
                    replayGame()
                }
                .font(.headline)
                .padding()
                .frame(maxWidth: .infinity)
                .background(Theme.accent)
                .foregroundColor(.white)
                .cornerRadius(12)

                Button("New Game") {
                    startNewGame()
                }
                .font(.headline)
                .padding()
                .frame(maxWidth: .infinity)
                .background(Theme.border)
                .foregroundColor(Theme.text)
                .cornerRadius(12)
            }
            .padding()
        }
        .navigationBarBackButtonHidden(true)
        .navigationDestination(isPresented: $goToReveal) {
            RoleRevealView()
                .environmentObject(gameState)
        }
        .navigationDestination(isPresented: $goToHome) {
            HomeView()
                .environmentObject(gameState)
        }
    }

    private func replayGame() {
        let imposterCount = gameState.players.filter { $0.isImposter }.count
        gameState.resetForReplay(imposterCount: imposterCount)
        goToReveal = true
    }

    private func startNewGame() {
        gameState.resetAll()
        goToHome = true
    }
}

#Preview {
    NavigationStack {
        ResultsView()
            .environmentObject({
                let state = GameState()
                state.players = [
                    Player(name: "Karena", isImposter: true),
                    Player(name: "Jonathan", isImposter: false),
                    Player(name: "Player 3", isImposter: false)
                ]
                state.secretWord = "Pizza"
                return state
            }())
    }
}
