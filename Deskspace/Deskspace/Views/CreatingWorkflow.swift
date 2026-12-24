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
        ScrollView {
            VStack {
                VStack(alignment: .leading, spacing: 24) {
                    VStack(alignment: .leading, spacing: 5) {
                        Text("Create")
                            .font(.largeTitle)
                            .bold()
                        Text("Build your own workflow with the apps of your choosing")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    
                    //Title
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Workflow Name")
                            .font(.title3)
                            .fontWeight(.bold)
                        TextField("Name", text: $NewTitle)
                            .textFieldStyle(.roundedBorder)
                    }
                    
                    Divider()
                    
                    //Apps
                    VStack(alignment: .leading, spacing: 14) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Apps")
                                .font(.title3)
                                .fontWeight(.bold)
                            Text("Choose the applications you would like in your workflow")
                                .font(.headline)
                                .fontWeight(.regular)
                                .foregroundStyle(.secondary)
                        }
                        
                        VStack(alignment: .leading, spacing: 10) {
                            TextField("Name", text: $DraftTitle)
                            TextField("Bundle", text: $DraftBundle)
                            
                            HStack {
                                Spacer()
                                
                                Button("Add App") {
                                    if !DraftTitle.isEmpty && !DraftBundle.isEmpty {
                                        NewApps.append(NewApp(title: DraftTitle, bundle: DraftBundle))
                                        DraftTitle = ""
                                        DraftBundle = ""
                                    }
                                }
                                .disabled(DraftTitle.isEmpty || DraftBundle.isEmpty)
                            }
                        }
                        
                        //Preview Apps
                        if !NewApps.isEmpty {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Added Apps")
                                    .font(.headline)
                                    .fontWeight(.regular)
                                    .foregroundStyle(.secondary)
                                ForEach(NewApps) {app in
                                    HStack {
                                        Image(systemName: "app.fill")
                                        
                                        VStack(alignment: .leading, spacing: 3) {
                                            Text(app.title)
                                                .font(.body.weight(.medium))
                                            Text(app.bundle)
                                                .font(.caption)
                                                .foregroundStyle(.secondary)
                                        }
                                    }
                                    
                                    Spacer()
                                }
                            }
                        }
                    }
                    
                    Divider()
                    
                    //Website
                    VStack(alignment: .leading, spacing: 14) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Websites")
                                .font(.title3)
                                .fontWeight(.bold)
                            Text("Choose the websites you would like in your workflow")
                                .font(.headline)
                                .fontWeight(.regular)
                                .foregroundStyle(.secondary)
                        }
                        
                        VStack(alignment: .leading, spacing: 10) {
                            TextField("Title", text: $DraftSiteTitle)
                            TextField("Website", text: $DraftWebsite)
                            
                            HStack {
                                Spacer()
                                
                                Button("Add Website") {
                                    if !DraftSiteTitle.isEmpty && !DraftWebsite.isEmpty {
                                        NewWebsites.append(NewWebsite(title: DraftSiteTitle, link: DraftWebsite))
                                        DraftSiteTitle = ""
                                        DraftWebsite = ""
                                    }
                                }
                                .disabled(DraftSiteTitle.isEmpty || DraftWebsite.isEmpty)
                            }
                        }
                        
                        //Preview Website
                        if !NewWebsites.isEmpty {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Added Websites")
                                    .font(.headline)
                                    .fontWeight(.regular)
                                    .foregroundStyle(.secondary)
                                ForEach(NewWebsites) {site in
                                    HStack {
                                        Image(systemName: "globe")
                                        
                                        VStack(alignment: .leading, spacing: 3) {
                                            Text(site.title)
                                                .font(.body.weight(.medium))
                                            Text(site.link)
                                                .font(.caption)
                                                .foregroundStyle(.secondary)
                                        }
                                    }
                                    
                                    Spacer()
                                }
                            }
                        }
                    }
                }
                .padding(15)
                
                Button("Create Workflow") {
                    if !NewTitle.isEmpty && (!NewApps.isEmpty || !NewWebsites.isEmpty) {
                        workflows.append(Workflow(title: NewTitle, websites: NewWebsites, apps: NewApps))
                        NewTitle = ""
                        NewApps = []
                        NewWebsites = []
                    }
                }
                .fontWeight(.semibold)
                .padding(20)
                .disabled(NewTitle.isEmpty || (NewApps.isEmpty && NewWebsites.isEmpty))
            }
            .padding(25)
        }
    }
}
