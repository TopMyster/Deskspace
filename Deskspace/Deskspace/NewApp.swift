import Foundation

struct NewApp: Identifiable {
    var id = UUID()
    var title: String
    var bundle: Bundle
    
    init(id: UUID = UUID(), title: String, bundle: Bundle) {
        self.id = id
        self.title = title
        self.bundle = bundle
    }
}
