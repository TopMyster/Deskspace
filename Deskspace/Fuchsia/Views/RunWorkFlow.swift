import SwiftUI
import SwiftData

struct RunWorkFlow: View {
    @Query var workflows: [Workflow]
    @Binding var CurrFlow: UUID
    @State private var StartHaptic: Bool = false
    var body: some View {
        if !workflows.isEmpty {
            if let workflow = workflows.first(where: { $0.id == CurrFlow }) {
                Text(workflow.title)
                    .font(.largeTitle)
                
                Button("Open Workflow", systemImage: "play.fill"){
                    RunFlow(current: workflow)
                    StartHaptic.toggle()
                }
                .buttonStyle(.borderless)
                .font(.title3)
                .padding(.horizontal, 10)
                .padding(.vertical, 5)
                .glassEffect(.regular)
                .sensoryFeedback(.alignment, trigger: StartHaptic)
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
        for app in (current.apps) {
            NSWorkspace.shared.open(app.app)
        }
        
        for site in (current.websites) {
            if let CurrLink = site.link {
                NSWorkspace.shared.open(CurrLink)
            }
        }
    }
}
