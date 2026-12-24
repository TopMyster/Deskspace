import SwiftUI

struct ContentView: View {
    @State var workflows: [Workflow] = []
    @State var CreatingFlow: Bool = false
    @State var CurrFlow: UUID = UUID()
    @State var isHoveredFlow: Bool = false
    @State var CurrHoveredFlow: UUID? = nil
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
                    HStack {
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
                        .listRowSeparator(.hidden)
                        .contextMenu {
                            Button(role: .destructive) {
                                workflows.removeAll { $0.id == CurrFlow }
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }
                        .onHover {hover in
                            isHoveredFlow = hover
                            CurrHoveredFlow = flow.id
                        }
                        if (isHoveredFlow && CurrHoveredFlow == flow.id) {
                            Button(role: .destructive) {
                                withAnimation(.spring) {
                                    workflows.removeAll { $0.id == flow.id }
                                }
                            } label: {
                                withAnimation(.spring) {
                                    Image(systemName: "multiply")
                                }
                            }
                            .buttonStyle(.borderless)
                            .padding(.horizontal, 15)
                        }
                    }
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .fill(flow.id == CurrFlow && !CreatingFlow ? .gray.opacity(0.2) : Color.clear)
                    )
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
