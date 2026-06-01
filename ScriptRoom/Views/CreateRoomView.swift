import SwiftUI

struct CreateRoomView: View {
    @State private var roomName = ""
    @State private var selectedScript = SampleData.scripts[0]
    @State private var isPrivate = false

    var body: some View {
        NavigationStack {
            Form {
                Section("Room") {
                    TextField("Room name", text: $roomName)
                    Toggle("Private room", isOn: $isPrivate)
                }

                Section("Script") {
                    Picker("Story", selection: $selectedScript) {
                        ForEach(SampleData.scripts) { script in
                            Text(script.title).tag(script)
                        }
                    }

                    VStack(alignment: .leading, spacing: 6) {
                        Text(selectedScript.summary)
                            .font(.subheadline)
                        Text("\(selectedScript.playerRange) · \(selectedScript.duration)")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    .padding(.vertical, 4)
                }

                Section {
                    Button {
                    } label: {
                        Label("Create Room", systemImage: "plus.circle.fill")
                            .frame(maxWidth: .infinity)
                    }
                    .disabled(roomName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
            .navigationTitle("Create")
        }
    }
}

#Preview {
    CreateRoomView()
}
