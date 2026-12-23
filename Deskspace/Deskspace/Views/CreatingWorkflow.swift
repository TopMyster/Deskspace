import SwiftUI

struct CreatingWorkflow: View {
    @State var NewTitle: String = ""
    @State var NewApps: [NewApp] = []
    @State private var DraftTitle: String = ""
    @State private var DraftBundle: String = ""
    @Binding var workflows: [Workflow]
    
    var body: some View {
        VStack(alignment: .leading) {
            Button("Add Workflow") {
                workflows.append(Workflow(title: NewTitle, apps: NewApps))
            }
            Text("Create")
                .font(.largeTitle)
            //Title
            VStack(alignment: .leading) {
                Text("Title")
                TextField("hi", text: $NewTitle)
            }
            //Apps
            VStack(alignment: .leading) {
                Text("Apps")
                TextField("Name", text: $DraftTitle)
                TextField("Bundle", text: $DraftBundle)
                
                Button("Add App") {
                    NewApps.append(NewApp(title: DraftTitle, bundle: Bundle(identifier: DraftBundle) ?? .main))
                }
            }
        }
    }
}
