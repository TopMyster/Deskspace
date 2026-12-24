import Foundation
import SwiftUI
import SwiftData

@Model
class Workflow: Identifiable {
    var id = UUID()
    var title: String
    var websites: [NewWebsite]
    var apps: [NewApp]
    
    init(id: UUID = UUID(), title: String, websites: [NewWebsite] = [], apps: [NewApp] = []) {
        self.id = id
        self.title = title
        self.websites = websites
        self.apps = apps
    }
}
