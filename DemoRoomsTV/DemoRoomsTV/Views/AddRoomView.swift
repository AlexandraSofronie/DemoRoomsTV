import SwiftUI

struct AddRoomView: View {
    
    @State private var name: String = ""
    @State private var capacity: Int = 0
    @State private var hasVideo: Bool = false
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Room Details")) {
                    TextField("Name", text: $name)
                    Stepper("Capacity: \(capacity)", value: $capacity, in: 1...50)
                    Toggle("Has Video", isOn: $hasVideo)
                }
                
            }
            .navigationBarTitle("Add room", displayMode: .inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction){
                    Button("Add"){print("TODO")}
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {print("TODO")}
                }
            }
        }
    }
}

#Preview {
    AddRoomView()
}
