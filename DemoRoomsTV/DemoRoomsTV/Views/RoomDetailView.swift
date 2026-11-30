import SwiftUI

struct RoomDetailView: View {
    @Environment(RoomViewModel.self) private var viewModel
    let room: Room

    var body: some View {
        VStack {
            Image(systemName: "photo")
                .resizable()
                .aspectRatio(contentMode: .fit)
            if room.hasVideo {
                Image(systemName: "video.fill")
                    .font(.title)
                    .padding(.all)
            }
            Button {
                viewModel.toggleFavorite(room)
            } label: {
                HStack {
                    Image(systemName: room.isFavorite ? "star.fill" : "star")
                        .foregroundColor(room.isFavorite ? .yellow : .gray)
                    Text(room.isFavorite ? "Unmark as Favorite" : "Mark as Favorite")
                        .font(.headline)
                }
            }
            .padding()
        }
        .navigationTitle(room.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        RoomDetailView(room: RoomStore.testData[0])
    }
    .environment(RoomViewModel())
}
