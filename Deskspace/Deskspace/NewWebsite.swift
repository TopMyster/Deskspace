import Foundation

struct NewWebsite: Identifiable {
    var id = UUID()
    var title: String
    var link: URL
    
    init(id: UUID = UUID(), title: String, link: URL) {
        self.id = id
        self.title = title
        self.link = link
    }
}
