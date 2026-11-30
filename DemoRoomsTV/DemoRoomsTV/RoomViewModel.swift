import SwiftUI
import Observation

@Observable
class RoomViewModel {
    var rooms: [Room] = RoomStore.testData

    func toggleFavorite(_ room: Room) {
        guard let index = rooms.firstIndex(where: { $0.id == room.id }) else { return }
        rooms[index].isFavorite.toggle()
    }

    func deleteRooms(at offsets: IndexSet) {
        rooms.remove(atOffsets: offsets)
    }
}
