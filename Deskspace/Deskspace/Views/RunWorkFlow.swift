import SwiftUI

struct RunWorkFlow: View {
    @Binding var workflows: [Workflow]
    @Binding var CurrFlow: UUID
    var body: some View {
        if !workflows.isEmpty {
            ForEach(workflows) { workflow in
                if CurrFlow == workflow.id {
                    Text(workflow.title)
                        .font(.largeTitle)
                }
            }
            
            Button("Start Workflow", systemImage: "play.fill"){
                
            }
            .buttonStyle(.borderless)
            .font(.title2)
            .padding(.horizontal, 15)
            .padding(.vertical, 10)
            .glassEffect(.regular)
        } else {
            Text("No workflows...")
                .font(.title)
                .opacity(0.3)
        }
    }
    
    func RunFlow() {
        
    }
}
