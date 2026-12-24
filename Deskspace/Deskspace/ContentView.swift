import SwiftUI

struct ContentView: View {
    @State var workflows: [Workflow] = []
    @State var CreatingFlow: Bool = false
    @State var CurrFlow: UUID = UUID()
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
                        Button {
                            withAnimation {
                                CurrFlow = flow.id
                                CreatingFlow = false
                            }
                        } label: {
                            HStack {
                                Text(flow.title)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                            }
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)
                        .background(
                            RoundedRectangle(cornerRadius: 8)
                                .fill(flow.id == CurrFlow && !CreatingFlow ? .gray.opacity(0.2) : Color.clear)
                        )
                        .listRowSeparator(.hidden)
                        .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                            Button(role: .destructive) {
                                workflows.removeAll { $0.id == CurrFlow }
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }
                        .contextMenu {
                            Button(role: .destructive) {
                                workflows.removeAll { $0.id == CurrFlow }
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }
                    }
            }
        }, detail: {
            let curr = workflows.first(where: { $0.id == CurrFlow })
            if CreatingFlow {
                CreatingWorkflow(CreatingFlow: $CreatingFlow, workflows: $workflows)
            } else {
                RunWorkFlow(workflows: $workflows, CurrFlow: $CurrFlow)
                    .navigationTitle((curr != nil) ? curr!.title : "Deskspace")
            }
        })
    }
}
