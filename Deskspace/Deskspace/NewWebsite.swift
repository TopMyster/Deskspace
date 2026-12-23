import Foundation

struct NewWebsite: Identifiable {
    var id = UUID()
    var title: String
    var link: String
    
    init(id: UUID = UUID(), title: String, link: String) {
        self.id = id
        self.title = title
        self.link = link
    }
}
