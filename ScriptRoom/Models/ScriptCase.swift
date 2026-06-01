import Foundation

struct ScriptCase: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let genre: String
    let duration: String
    let playerRange: String
    let language: String
    let mood: String
    let summary: String
}
