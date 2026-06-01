import Foundation

enum SampleData {
    static let scripts: [ScriptCase] = [
        ScriptCase(
            title: "Midnight at Adlerhof",
            genre: "Mystery",
            duration: "90 min",
            playerRange: "5-7 players",
            language: "EN / DE",
            mood: "Candlelit, tense, social deduction",
            summary: "A private dinner in a Black Forest manor turns into a locked-room accusation game."
        ),
        ScriptCase(
            title: "Last Train to Berlin",
            genre: "Thriller",
            duration: "75 min",
            playerRange: "4-6 players",
            language: "EN",
            mood: "Fast, cinematic, suspicion-heavy",
            summary: "Every passenger has a secret, and one briefcase decides who leaves the train."
        ),
        ScriptCase(
            title: "The Silent Gallery",
            genre: "Emotional",
            duration: "120 min",
            playerRange: "6 players",
            language: "EN / ZH",
            mood: "Slow-burn, character-driven",
            summary: "A missing painter's final exhibition reveals six versions of the same heartbreak."
        )
    ]

    static let rooms: [Room] = [
        Room(
            title: "Friday Night Mystery",
            script: scripts[0],
            host: "Mia",
            status: .recruiting,
            players: [
                Player(name: "Mia", role: "Host", isReady: true),
                Player(name: "Leo", role: "Detective", isReady: true),
                Player(name: "Ana", role: "Guest", isReady: false)
            ],
            maxPlayers: 7
        ),
        Room(
            title: "Berlin Beta Test",
            script: scripts[1],
            host: "Quian",
            status: .ready,
            players: [
                Player(name: "Quian", role: "Host", isReady: true),
                Player(name: "Jonas", role: "Passenger", isReady: true),
                Player(name: "Sara", role: "Courier", isReady: true),
                Player(name: "Nina", role: "Doctor", isReady: true)
            ],
            maxPlayers: 6
        )
    ]
}
