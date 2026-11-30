import SwiftUI

struct RoomStore{
    
    static let testData = [
        Room(name: "ObservationDeck", capacity: 6, hasVideo: true, isFavorite: true),
        Room(name: "ExecutiveSuite", capacity: 8, hasVideo: false),
        Room(name: "CharterJet", capacity: 16, hasVideo: true),
        Room(name: "Durgeon", capacity: 10, hasVideo: true),
        Room(name: "Panorama", capacity: 12, hasVideo: false),
        Room(name: "OceanFront", capacity: 8, hasVideo: false),
        Room(name: "RainbowRoom", capacity: 10, hasVideo: true)
    ]
}

