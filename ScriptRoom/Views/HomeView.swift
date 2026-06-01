import SwiftUI

struct HomeView: View {
    private let scripts = SampleData.scripts

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("ScriptRoom")
                            .font(.largeTitle.bold())
                        Text("Multiplayer story rooms for mystery, emotion, and live narrative play.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(20)
                    .background(
                        LinearGradient(
                            colors: [Color.red.opacity(0.18), Color.indigo.opacity(0.14)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 8))

                    VStack(alignment: .leading, spacing: 12) {
                        Text("Featured Scripts")
                            .font(.headline)

                        ForEach(scripts) { script in
                            ScriptCard(script: script)
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Discover")
        }
    }
}

private struct ScriptCard: View {
    let script: ScriptCase

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text(script.genre)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.red)
                Spacer()
                Label(script.duration, systemImage: "clock")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Text(script.title)
                .font(.title3.bold())

            Text(script.summary)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            HStack {
                Label(script.playerRange, systemImage: "person.2")
                Spacer()
                Text(script.language)
            }
            .font(.caption)
            .foregroundStyle(.secondary)
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}

#Preview {
    HomeView()
}
