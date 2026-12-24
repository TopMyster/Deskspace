import Foundation
import SwiftData

@Model
final class NewWebsite: Identifiable {
    var id = UUID()
    var title: String
    var link: URL?
    
    init(id: UUID = UUID(), title: String, link: URL? = nil) {
        self.id = id
        self.title = title
        self.link = link
    }
}
