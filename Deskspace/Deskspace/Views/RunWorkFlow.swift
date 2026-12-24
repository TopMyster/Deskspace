import SwiftUI

struct RunWorkFlow: View {
    @Binding var workflows: [Workflow]
    @Binding var CurrFlow: UUID
    var body: some View {
        if !workflows.isEmpty {
            if let workflow = workflows.first(where: { $0.id == CurrFlow }) {
                Text(workflow.title)
                    .font(.largeTitle)
                
                Button("Start Workflow", systemImage: "play.fill"){
                    RunFlow(current: workflow)
                }
                .buttonStyle(.borderless)
                .font(.title2)
                .padding(.horizontal, 15)
                .padding(.vertical, 10)
                .glassEffect(.regular)
            }
            
        } else {
            Text("No workflows...")
                .font(.title)
                .opacity(0.3)
                .padding(5)
            Text("Go to the + tab to create a new workflow")
                .font(.title3)
                .foregroundStyle(.secondary)
                .opacity(0.3)
        }
    }
    
    func RunFlow(current: Workflow) {
        for app in (current.apps!) {
            if let CurrBundle = NSWorkspace.shared.urlForApplication(withBundleIdentifier: app.bundle) {
                NSWorkspace.shared.open(CurrBundle)
            }
        }
        
        for site in (current.websites!) {
            if let CurrLink = URL(string: site.link) {
                NSWorkspace.shared.open(CurrLink)
            }
        }
    }
}
