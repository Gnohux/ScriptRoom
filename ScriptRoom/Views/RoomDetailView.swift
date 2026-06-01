import SwiftUI

struct RoomDetailView: View {
    let room: Room

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading, spacing: 8) {
                    Text(room.script.title)
                        .font(.largeTitle.bold())
                    Text(room.script.mood)
                        .foregroundStyle(.secondary)
                }

                HStack(spacing: 12) {
                    InfoTile(title: "Host", value: room.host, icon: "crown.fill")
                    InfoTile(title: "Players", value: "\(room.players.count)/\(room.maxPlayers)", icon: "person.3.fill")
                }

                VStack(alignment: .leading, spacing: 12) {
                    Text("Players")
                        .font(.headline)

                    ForEach(room.players) { player in
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(player.name)
                                    .font(.body.weight(.semibold))
                                Text(player.role)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }

                            Spacer()

                            Image(systemName: player.isReady ? "checkmark.circle.fill" : "circle")
                                .foregroundStyle(player.isReady ? .green : .secondary)
                        }
                        .padding()
                        .background(Color(.secondarySystemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                }

                Button {
                } label: {
                    Label("Join Room", systemImage: "person.badge.plus")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .tint(.red)
            }
            .padding()
        }
        .navigationTitle(room.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct InfoTile: View {
    let title: String
    let value: String
    let icon: String

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Image(systemName: icon)
                .foregroundStyle(.red)
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
            Text(value)
                .font(.headline)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}

#Preview {
    NavigationStack {
        RoomDetailView(room: SampleData.rooms[0])
    }
}
