import Foundation

struct NewApp: Identifiable {
    var id = UUID()
    var title: String
    var bundle: String
    
    init(id: UUID = UUID(), title: String, bundle: String) {
        self.id = id
        self.title = title
        self.bundle = bundle
    }
}
