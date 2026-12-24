import SwiftUI
import SwiftData

@main struct Deskflow: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: Workflow.self)
        }
    }
}
