import SwiftUI

struct PlayerSetupView: View {
    @EnvironmentObject var gameState: GameState

    @State private var playerCount = 4
    @State private var imposterCount = 1

    var body: some View {
        ZStack {
            Theme.bg
                .ignoresSafeArea()

            Form {
                Section {
                    Stepper("Players: \(playerCount)", value: $playerCount, in: 3...10)
                    Stepper("Imposters: \(imposterCount)", value: $imposterCount, in: 1...2)
                }

                Section {
                    NavigationLink {
                        PlayerNamesView(
                            playerCount: playerCount,
                            imposterCount: imposterCount
                        )
                        .environmentObject(gameState)
                    } label: {
                        Text("Enter Names")
                            .font(.headline)
                    }
                }
            }
            .scrollContentBackground(.hidden)
        }
        .navigationTitle("Setup")
    }
}
