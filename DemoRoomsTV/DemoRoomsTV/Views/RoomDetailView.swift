import SwiftUI

struct RoomDetailView: View {
    let room = RoomStore.testData[0]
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
            Button(action: {print("TODO")}) {
                HStack {
                    Image(systemName: room.isFavorite ? "star.fill" : "star")
                        .foregroundColor(room.isFavorite ? .yellow : .gray)
                    Text(room.isFavorite ? "Unmark as Favorite" : "Mark as Favorite")
                        .font(.headline)
                }
            }
            .padding()
        }
        .navigationTitle("\(room.name)").navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    RoomDetailView()
}
