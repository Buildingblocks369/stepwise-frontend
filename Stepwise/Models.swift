import Foundation

struct Task: Identifiable, Codable, Hashable {
    let id: UUID
    let question: String
    let steps: [Step]
    let youtubeSearchQuery: String // For the "Watch Video" button
}

struct Step: Identifiable, Codable, Hashable {
    let id: Int
    let instruction: String // One clear action
    let reassurance: String? // Optional calming text
    let symbol: String // SF Symbol name
}
