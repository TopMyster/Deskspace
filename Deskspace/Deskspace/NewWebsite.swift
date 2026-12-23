import Foundation

struct NewWebsite {
    var title: String
    var link: URL
    
    init(title: String, link: URL) {
        self.title = title
        self.link = link
    }
}
