import SwiftUI

struct RoomListView: View {
    private let rooms = SampleData.rooms

    var body: some View {
        NavigationStack {
            List(rooms) { room in
                NavigationLink(value: room) {
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text(room.title)
                                .font(.headline)
                            Spacer()
                            Text(room.status.rawValue)
                                .font(.caption.weight(.semibold))
                                .foregroundStyle(statusColor(room.status))
                        }

                        Text(room.script.title)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)

                        HStack {
                            Label(room.host, systemImage: "crown")
                            Spacer()
                            Label("\(room.players.count)/\(room.maxPlayers)", systemImage: "person.3")
                        }
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    }
                    .padding(.vertical, 6)
                }
            }
            .navigationTitle("Rooms")
            .navigationDestination(for: Room.self) { room in
                RoomDetailView(room: room)
            }
        }
    }

    private func statusColor(_ status: RoomStatus) -> Color {
        switch status {
        case .recruiting:
            return .orange
        case .ready:
            return .green
        case .inProgress:
            return .blue
        }
    }
}

#Preview {
    RoomListView()
}
