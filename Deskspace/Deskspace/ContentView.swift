import SwiftUI

struct ContentView: View {
    @State var workflows: [Workflow] = []
    @State var CreatingFlow = false
    var body: some View {
        NavigationSplitView(sidebar: {
            HStack {
                Button {
                    withAnimation(.spring) {
                        CreatingFlow = true
                    }
                } label: {
                    Image(systemName: "plus")
                        .padding(.horizontal, 20)
                        .padding(.vertical, 5)
                }
                .buttonStyle(.borderless)
                .glassEffect(CreatingFlow ? .regular : .identity)
                .sensoryFeedback(.alignment, trigger: CreatingFlow)
                
                Button {
                    withAnimation(.spring) {
                        CreatingFlow = false
                    }
                } label: {
                    Image(systemName: "play.fill")
                        .padding(.horizontal, 20)
                        .padding(.vertical, 5)
                }
                .buttonStyle(.borderless)
                .glassEffect(!CreatingFlow ? .regular : .identity)
            }
            List {
                ForEach(workflows) { flow in
                    Text(flow.title)
                }
            }
        }, detail: {
            if CreatingFlow {
                CreatingWorkflow(workflows: $workflows)
            } else {
                RunWorkFlow()
            }
        })
    }
}
