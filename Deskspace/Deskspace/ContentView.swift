import SwiftUI

struct ContentView: View {
    @State var workflows: [Workflow] = []
    @State var CreatingFlow = false
    var body: some View {
        NavigationSplitView(sidebar: {
            HStack {
                Button {
                    CreatingFlow = true
                } label: {
                    Image(systemName: "plus")
                }
                .buttonStyle(.borderless)
                .padding(.horizontal, 20)
                .padding(.vertical, 5)
                .glassEffect(CreatingFlow ? .regular : .identity)
                
                Button {
                    CreatingFlow = false
                } label: {
                    Image(systemName: "play.fill")
                }
                .buttonStyle(.borderless)
                .padding(.horizontal, 20)
                .padding(.vertical, 5)
                .glassEffect(!CreatingFlow ? .regular : .identity)
            }
            List {
                ForEach(workflows) { flow in
                    Text(flow.title)
                }
            }
        }, detail: {
            if CreatingFlow {
                CreatingWorkflow()
            } else {
                RunWorkFlow()
            }
        })
    }
}
