import Foundation

enum RoomStatus: String {
    case recruiting = "Recruiting"
    case ready = "Ready"
    case inProgress = "In Progress"
}

struct Player: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let role: String
    let isReady: Bool
}

struct Room: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let script: ScriptCase
    let host: String
    let status: RoomStatus
    let players: [Player]
    let maxPlayers: Int
}
