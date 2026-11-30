import SwiftUI

struct ContentView: View {
    @Environment(RoomViewModel.self) private var viewModel

    var body: some View {
        NavigationStack {
            List {
                ForEach(viewModel.rooms) { room in
                    NavigationLink {
                        RoomDetailView(room: room)
                    } label: {
                        RoomRowView(room: room)
                    }
                }
                .onDelete(perform: remove)
            }
            .navigationTitle("Rooms")
        }
    }

    func remove(at offsets: IndexSet) {
        viewModel.deleteRooms(at: offsets)      
    }
}

#Preview {
    ContentView().environment(RoomViewModel())
}
