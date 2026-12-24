import Foundation
import AppKit
import SwiftData

@Model
final class NewApp: Identifiable {
    var id = UUID()
    var title: String
    var app: URL
    var icon: NSImage {
        NSWorkspace.shared.icon(forFile: app.path)
    }
    
    init(id: UUID = UUID(), title: String, app: URL) {
        self.id = id
        self.title = title
        self.app = app
    }
}
