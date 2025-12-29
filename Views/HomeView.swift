import SwiftUI

struct HomeView: View {
    @EnvironmentObject var gameState: GameState

    var body: some View {
        ZStack {
            Theme.bg
                .ignoresSafeArea()

            VStack(spacing: 28) {
                // Title
                VStack(spacing: 8) {
                    Text("IMposter")
                        .font(.system(size: 36, weight: .heavy))
                        .foregroundColor(Theme.text)

                    Text("A party guessing game")
                        .font(.subheadline)
                        .foregroundColor(Theme.textSecondary)
                }
                .padding(.top, 80)

                Spacer()

                // Start Game
                NavigationLink {
                    CategorySelectView()
                        .environmentObject(gameState)
                } label: {
                    Text("Start Game")
                        .font(.headline)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Theme.accent)
                        .foregroundColor(.white)
                        .cornerRadius(14)
                }

                // How to Play
                NavigationLink {
                    RulesView()
                        .environmentObject(gameState)
                } label: {
                    Text("How to Play")
                        .font(.headline)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .foregroundColor(Theme.text)
                        .overlay(
                            RoundedRectangle(cornerRadius: 14)
                                .stroke(Theme.border, lineWidth: 1)
                        )
                }

                Spacer(minLength: 40)
            }
            .padding()
        }
    }
}

#Preview {
    NavigationStack {
        HomeView()
            .environmentObject(GameState())
    }
}
