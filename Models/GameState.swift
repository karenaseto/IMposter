import Foundation
import Combine

class GameState: ObservableObject {
    @Published var players: [Player] = []
    @Published var currentPlayerIndex: Int = 0
    @Published var secretWord: String = ""

    // MARK: - Categories
    @Published var selectedCategory: Category?

    let categories: [Category] = [
        Category(
            name: "Movie Stars",
            words: [
                "Leonardo DiCaprio", "Scarlett Johansson", "Brad Pitt",
                "Margot Robbie", "Denzel Washington", "Ryan Gosling",
                "Natalie Portman", "Tom Cruise", "Zendaya",
                "Keanu Reeves", "Emma Stone", "Robert Downey Jr."
            ]
        ),
        Category(
            name: "Influencers",
            words: [
                "MrBeast", "Kai Cenat", "Charli D'Amelio",
                "Addison Rae", "Emma Chamberlain",
                "Logan Paul", "Jake Paul", "Pokimane",
                "Alix Earle", "IShowSpeed", "JasontheWeen",
                "StableRonaldo",
            ]
        ),
        Category(
            name: "Movies",
            words: [
                "Inception", "Interstellar", "Titanic",
                "Avatar", "The Matrix", "Oppenheimer",
                "Barbie", "The Dark Knight",
                "Gladiator", "Jurassic Park"
            ]
        ),
        Category(
            name: "TV Shows",
            words: [
                "Breaking Bad", "Stranger Things",
                "Game of Thrones", "The Office",
                "Euphoria", "Friends",
                "The Bear", "Succession"
            ]
        ),
        Category(
            name: "Food and Drinks",
            words: [
                "Pizza", "Sushi", "Tacos",
                "Burger", "Agua Frescas",
                "Ice Cream", "Boba", "Coke"
            ]
        ),
        Category(
            name: "Places",
            words: [
                "New York", "Paris", "Tokyo",
                "Los Angeles", "Rome",
                "London", "Dubai", "Las Vegas",
                "California", "Texas", "Berlin"
            ]
        ),
        Category(
            name: "Brands",
            words: [
                "Apple", "Nike", "Tesla",
                "Google", "Amazon",
                "Adidas", "Coca-Cola", "Netflix"
            ]
        ),
        Category(
            name: "Video Games",
            words: [
                "Minecraft", "Fortnite", "Call of Duty",
                "GTA", "Valorant",
                "Zelda", "Mario Kart"
            ]
        ),
        Category(
            name: "Music Artists",
            words: [
                "Drake", "Taylor Swift",
                "Beyoncé", "Kanye West",
                "Bad Bunny", "The Weeknd",
                "Ariana Grande"
            ]
        ),
        Category(
            name: "Pop Culture",
            words: [
                "Chronically Online","Rizz",
                "Main Character Energy","The Oscars",
                "Grammy Awards","Soft Launching",
                "NPC Streaming","Brainrot",
                "Wicked","TikTok",
                "Cancel Culture","Situationship",

            ]
        ),

        Category(
            name: "Sports Players",
            words: [
                "LeBron James", "Lionel Messi",
                "Cristiano Ronaldo", "Steph Curry",
                "Tom Brady", "Serena Williams",
                "Shohei Ohtani"
            ]
        ),
        Category(
            name: "Random",
            words: [],
            isRandom: true
        )
    ]

    // MARK: - Game Logic

    func startGame(imposterCount: Int) {
        guard let category = selectedCategory else {
            secretWord = "Word"
            return
        }

        secretWord = category.words.randomElement() ?? "Word"
        currentPlayerIndex = 0

        for i in players.indices {
            players[i].isImposter = false
        }

        let shuffled = players.indices.shuffled()
        for i in 0..<imposterCount {
            players[shuffled[i]].isImposter = true
        }
    }

    // Random category picker (Option A)
    func selectRandomCategory() {
        let realCategories = categories.filter { !$0.isRandom }
        selectedCategory = realCategories.randomElement()
    }

    func resetForReplay(imposterCount: Int) {
        currentPlayerIndex = 0
        startGame(imposterCount: imposterCount)
    }

    func resetAll() {
        players = []
        currentPlayerIndex = 0
        secretWord = ""
        selectedCategory = nil
    }
}
