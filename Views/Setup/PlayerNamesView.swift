import SwiftUI

struct PlayerNamesView: View {
    @EnvironmentObject var gameState: GameState

    let playerCount: Int
    let imposterCount: Int

    @State private var names: [String]
    @State private var goToReveal = false

    init(playerCount: Int, imposterCount: Int) {
        self.playerCount = playerCount
        self.imposterCount = imposterCount
        _names = State(initialValue: Array(repeating: "", count: playerCount))
    }

    var body: some View {
        ZStack {
            Theme.bg
                .ignoresSafeArea()

            VStack {
                Form {
                    ForEach(0..<playerCount, id: \.self) { i in
                        TextField("Player \(i + 1)", text: $names[i])
                    }
                }
                .scrollContentBackground(.hidden)

                Button("Start Game") {
                    setupGameSafely()
                }
                .font(.headline)
                .padding()
                .frame(maxWidth: .infinity)
                .background(Theme.accent)
                .foregroundColor(.white)
                .cornerRadius(12)
                .padding()
            }
        }
        .navigationTitle("Player Names")
        .navigationBarBackButtonHidden(true)
        .navigationDestination(isPresented: $goToReveal) {
            RoleRevealView()
                .environmentObject(gameState)
        }
    }

    // MARK: - Game Setup

    private func setupGameSafely() {
        let builtPlayers = names.enumerated().map { index, name in
            Player(name: name.isEmpty ? "Player \(index + 1)" : name)
        }

        gameState.currentPlayerIndex = 0
        gameState.players = builtPlayers
        gameState.startGame(imposterCount: imposterCount)

        goToReveal = true
    }
}

#Preview {
    NavigationStack {
        PlayerNamesView(playerCount: 4, imposterCount: 1)
            .environmentObject(GameState())
    }
}
