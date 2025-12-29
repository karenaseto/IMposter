import SwiftUI

struct CategorySelectView: View {
    @EnvironmentObject var gameState: GameState

    private let columns = [
        GridItem(.flexible(), spacing: 14),
        GridItem(.flexible(), spacing: 14)
    ]

    var body: some View {
        ZStack {
            Theme.bg
                .ignoresSafeArea()

            VStack(spacing: 20) {
                Text("Choose a Category")
                    .font(.title)
                    .bold()
                    .foregroundColor(Theme.text)

                // User-scrollable category grid
                ScrollView {
                    LazyVGrid(columns: columns, spacing: 16) {
                        ForEach(Array(gameState.categories.enumerated()), id: \.element.id) { index, category in
                            CategoryCard(
                                title: category.name,
                                color: cardColor(for: index),
                                isSelected: gameState.selectedCategory?.id == category.id
                            ) {
                                handleCategoryTap(category)
                            }
                        }
                    }
                    // Critical fix: keeps borders safely away from phone edges
                    .padding(.horizontal, 10)
                    .padding(.vertical, 8)
                }

                NavigationLink {
                    PlayerSetupView()
                        .environmentObject(gameState)
                } label: {
                    Text("Continue")
                        .font(.headline)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(
                            gameState.selectedCategory == nil
                            ? Theme.border
                            : Theme.accent
                        )
                        .foregroundColor(Theme.text)
                        .cornerRadius(12)
                }
                .disabled(gameState.selectedCategory == nil)
            }
            .padding()
        }
        .navigationBarBackButtonHidden(true)
    }

    // MARK: - Helpers

    private func handleCategoryTap(_ category: Category) {
        if category.isRandom {
            gameState.selectRandomCategory()
        } else {
            gameState.selectedCategory = category
        }
    }

    private func cardColor(for index: Int) -> Color {
        let palette: [Color] = [
            Color(red: 0.70, green: 0.20, blue: 1.00), // purple
            Color(red: 1.00, green: 0.25, blue: 0.55), // pink
            Color(red: 0.20, green: 0.65, blue: 1.00), // blue
            Color(red: 0.15, green: 0.90, blue: 0.55), // green
            Color(red: 1.00, green: 0.60, blue: 0.15), // orange
            Color(red: 0.20, green: 0.85, blue: 0.85)  // teal
        ]
        return palette[index % palette.count]
    }
}

// MARK: - Category Card

private struct CategoryCard: View {
    let title: String
    let color: Color
    let isSelected: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(color.opacity(isSelected ? 0.55 : 0.40))

                // Inner highlight (no blur = no bleed)
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.white.opacity(isSelected ? 0.08 : 0))
                    .blendMode(.overlay)

                RoundedRectangle(cornerRadius: 16)
                    .stroke(
                        isSelected
                        ? Color.white.opacity(0.95)
                        : Color.white.opacity(0.18),
                        lineWidth: isSelected ? 2 : 1
                    )

                Text(title)
                    .font(.system(size: 18, weight: .heavy))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                    .padding(.horizontal, 12)
            }
            .frame(height: 104)
        }
        .buttonStyle(.plain)
        .scaleEffect(isSelected ? 1.03 : 1.0)
        .animation(.easeOut(duration: 0.12), value: isSelected)
    }
}

#Preview {
    NavigationStack {
        CategorySelectView()
            .environmentObject(GameState())
    }
}
