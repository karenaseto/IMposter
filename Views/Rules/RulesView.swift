import SwiftUI

struct RulesView: View {
    @EnvironmentObject var gameState: GameState

    var body: some View {
        ZStack {
            Theme.bg
                .ignoresSafeArea()

            VStack(spacing: 20) {
                Text("Rules")
                    .font(.title)
                    .bold()
                    .foregroundColor(Theme.text)

                Text("""
                One or two players are imposters.
                Everyone else sees the secret word.
                Imposters do not know the word.
                Discuss and figure out who the imposters are.
                """)
                .multilineTextAlignment(.center)
                .foregroundColor(Theme.textSecondary)

                NavigationLink {
                    CategorySelectView()
                        .environmentObject(gameState)
                } label: {
                    Text("Continue")
                        .font(.headline)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Theme.accent)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
            }
            .padding()
        }
        .navigationBarBackButtonHidden(true)
    }
}
