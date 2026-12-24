import Foundation
import AppKit

struct NewApp: Identifiable {
    var id = UUID()
    var title: String
    var app: URL
    var icon: NSImage
    
    init(id: UUID = UUID(), title: String, app: URL, icon: NSImage) {
        self.id = id
        self.title = title
        self.app = app
        self.icon = icon
    }
}
