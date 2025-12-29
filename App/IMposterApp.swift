import SwiftUI

@main
struct IMposterApp: App {
    @StateObject private var gameState = GameState()

    var body: some Scene {
        WindowGroup {
            NavigationStack {
                HomeView()
                    .environmentObject(gameState)
            }
            .preferredColorScheme(.dark)
        }
    }
}
