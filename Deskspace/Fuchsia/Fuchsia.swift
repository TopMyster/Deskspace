import SwiftUI
import SwiftData

@main struct Fuchsia: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: Workflow.self)
        }
    }
}
