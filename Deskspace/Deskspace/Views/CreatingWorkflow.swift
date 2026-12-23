import SwiftUI

struct CreatingWorkflow: View {
    @State var NewTitle: String = ""
    @State var NewApps: [NewApp] = []
    @State private var DraftTitle: String = ""
    @State private var DraftBundle: String = ""
    @Binding var workflows: [Workflow]
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("Create")
                .font(.largeTitle)
                .bold()
            Button("Add Workflow") {
                workflows.append(Workflow(title: NewTitle, apps: NewApps))
            }
            //Title
            VStack(alignment: .leading) {
                Text("Title")
                    .font(.title3)
                TextField("hi", text: $NewTitle)
            }
            //Apps
            VStack(alignment: .leading) {
                Text("Apps")
                    .font(.title3)
                TextField("Name", text: $DraftTitle)
                TextField("Bundle", text: $DraftBundle)
                
                Button("Add App") {
                    if !DraftTitle.isEmpty && !DraftBundle.isEmpty {
                        NewApps.append(NewApp(title: DraftTitle, bundle: DraftBundle))
                        DraftTitle = ""
                        DraftBundle = ""
                    }
                }
                
                //Preview Apps
                VStack {
                    Text("Preview Apps")
                        .font(.title)
                    ForEach(NewApps) {app in
                        Text(app.title)
                            .font(.title2)
                        Text(app.bundle)
                            .font(.title2)
                    }
                }
            }
        }
        .padding(10)
    }
}
