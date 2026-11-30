import SwiftUI

@main
struct DemoRoomsTVApp: App {
    @State private var viewModel = RoomViewModel()

    var body: some Scene {
        WindowGroup {
            ContentView().environment(viewModel)
        }
    }
}
