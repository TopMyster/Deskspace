import SwiftUI
internal import UniformTypeIdentifiers
internal import System

struct CreatingWorkflow: View {
    @Binding var CreatingFlow: Bool
    @State var NewTitle: String = ""
    @State var NewApps: [NewApp] = []
    @State var NewWebsites: [NewWebsite] = []
    @State private var DraftTitle: String = ""
    @State private var DraftApp: URL = URL(filePath: "")!
    @State private var DraftIcon: NSImage? = nil
    @State private var DraftSiteTitle: String = ""
    @State private var DraftWebsite: String = ""
    @Binding var workflows: [Workflow]
    @State private var Picker: Bool = false
    @State private var isHoveredSite: Bool = false
    @State private var isHoveredApp: Bool = false
    @State private var currHoveredSite: UUID? = nil
    @State private var currHoveredApp: UUID? = nil
    var body: some View {
        ScrollView {
            VStack {
                VStack(alignment: .leading, spacing: 24) {
                    VStack(alignment: .leading, spacing: 5) {
                        Text("Create")
                            .font(.largeTitle)
                            .bold()
                        Text("Build your own workflow with the apps of your choosing")
                            .font(.title3)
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
                            HStack {
                                
                                Button("Add App") {
                                    Picker.toggle()
                                }
                                .fileImporter(isPresented: $Picker, allowedContentTypes: [.application], allowsMultipleSelection: true)
                                {result in
                                    if case .success(let urls) = result {
                                        for url in urls {
                                            DraftTitle = url.deletingPathExtension().lastPathComponent
                                            DraftApp = url
                                            DraftIcon = NSWorkspace.shared.icon(forFile: url.path())
                                            NewApps.append(NewApp(title: DraftTitle, app: DraftApp, icon: DraftIcon!))
                                            DraftIcon = nil
                                            DraftTitle = ""
                                            DraftApp = URL(filePath: "")
                                        }
                                    }
                                }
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
                                        Image(nsImage: app.icon)
                                        
                                        VStack(alignment: .leading, spacing: 3) {
                                            Text(app.title)
                                                .font(.body.weight(.medium))
                                        }
                                        if isHoveredApp && currHoveredApp == app.id {
                                            Button(role: .destructive) {
                                                withAnimation(.spring) {
                                                    NewApps.removeAll { $0.id == app.id }
                                                }
                                            } label: {
                                                withAnimation(.spring) {
                                                    Image(systemName: "multiply")
                                                }
                                            }
                                            .buttonStyle(.borderless)
                                            .padding(.horizontal, 15)
                                        }
                                        
                                        Spacer()
                                    }
                                    .onHover {hover in
                                        withAnimation(.snappy) {
                                            isHoveredApp = hover
                                            currHoveredApp = app.id
                                        }
                                    }
                                    .contextMenu {
                                        Button(role: .destructive) {
                                            NewApps.removeAll { $0.id == app.id }
                                        } label: {
                                            Label("Delete", systemImage: "trash")
                                        }
                                    }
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
                                        NewWebsites.append(NewWebsite(title: DraftSiteTitle, link: URL(string: DraftWebsite)))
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
                                            Text(site.link!.description)
                                                .font(.caption)
                                                .foregroundStyle(.secondary)
                                        }
                                        if isHoveredSite && currHoveredSite == site.id {
                                            Button(role: .destructive) {
                                                withAnimation(.spring) {
                                                    NewWebsites.removeAll { $0.id == site.id }
                                                }
                                            } label: {
                                                withAnimation(.spring) {
                                                    Image(systemName: "multiply")
                                                }
                                            }
                                            .buttonStyle(.borderless)
                                            .padding(.horizontal, 15)
                                        }
                                        
                                        Spacer()
                                    }
                                    .onHover {hover in
                                        withAnimation(.snappy) {
                                            isHoveredSite = hover
                                            currHoveredSite = site.id
                                        }
                                    }
                                    .contextMenu {
                                        Button(role: .destructive) {
                                            withAnimation(.spring) {
                                                NewWebsites.removeAll { $0.id == site.id }
                                            }
                                        } label: {
                                            Label("Delete", systemImage: "trash")
                                        }
                                    }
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
                        CreatingFlow = false                        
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
