import Foundation
import SwiftUI

struct Workflow: Identifiable {
    var id = UUID()
    var title: String
    var websites: [NewWebsite]?
    var apps: [NewApp]?
    
    init(id: UUID = UUID(), title: String, websites: [NewWebsite]? = nil, apps: [NewApp]? = nil) {
        self.id = id
        self.title = title
        self.websites = websites
        self.apps = apps
    }
}
