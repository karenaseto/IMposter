import Foundation

struct Category: Identifiable, Equatable {
    let id = UUID()
    let name: String
    let words: [String]
    let isRandom: Bool

    init(name: String, words: [String], isRandom: Bool = false) {
        self.name = name
        self.words = words
        self.isRandom = isRandom
    }
}
