import Foundation

struct Room: Identifiable {
    let id = UUID()
    var name:String
    var capacity: Int
    var hasVideo = false
    var isFavorite = false
}
