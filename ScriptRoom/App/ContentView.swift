import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Discover", systemImage: "sparkles")
                }

            RoomListView()
                .tabItem {
                    Label("Rooms", systemImage: "person.3.sequence.fill")
                }

            CreateRoomView()
                .tabItem {
                    Label("Create", systemImage: "plus.circle.fill")
                }
        }
        .tint(.red)
    }
}

#Preview {
    ContentView()
}
