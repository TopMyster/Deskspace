import Foundation

struct NewApp {
    var title: String
    var bundle: Bundle
    
    init(title: String, bundle: Bundle) {
        self.title = title
        self.bundle = bundle
    }
}
