import SwiftUI

struct CreatingWorkflow: View {
    @State var NewTitle: String = ""
    @State var NewApps: [NewApp] = []
    @State var NewWebsites: [NewWebsite] = []
    @State private var DraftTitle: String = ""
    @State private var DraftBundle: String = ""
    @State private var DraftSiteTitle: String = ""
    @State private var DraftWebsite: String = ""
    @Binding var workflows: [Workflow]
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("Create")
                .font(.largeTitle)
                .bold()
            Button("Add Workflow") {
                if !NewTitle.isEmpty && (!NewApps.isEmpty || !NewWebsites.isEmpty) {
                    workflows.append(Workflow(title: NewTitle, websites: NewWebsites, apps: NewApps))
                    NewTitle = ""
                    NewApps = []
                    NewWebsites = []
                }
            }
            //Title
            VStack(alignment: .leading) {
                Text("Title")
                    .font(.title3)
                TextField("Title", text: $NewTitle)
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
            //Websites
            VStack(alignment: .leading) {
                Text("Websites")
                    .font(.title3)
                TextField("Name", text: $DraftSiteTitle)
                TextField("Link", text: $DraftWebsite)
                
                Button("Add Website") {
                    if !DraftSiteTitle.isEmpty && !DraftWebsite.isEmpty {
                        NewWebsites.append(NewWebsite(title: DraftSiteTitle, link: DraftWebsite))
                        DraftSiteTitle = ""
                        DraftWebsite = ""
                    }
                }
                
                //Preview Apps
                VStack {
                    Text("Preview Website")
                        .font(.title)
                    ForEach(NewWebsites) {site in
                        Text(site.title)
                            .font(.title2)
                        Text(site.link)
                            .font(.title2)
                    }
                }
            }
        }
        .padding(15)
    }
}
