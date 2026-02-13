import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: [SortDescriptor<Item>(\.isCompleted, order: .forward), SortDescriptor<Item>(\.createdAt, order: .reverse)]) private var items: [Item]
    
    @State private var showingAddSheet = false
    @State private var showingSettings = false
    @State private var itemToEdit: Item?
    
    var body: some View {
        NavigationStack {
            ZStack {
                BackgroundView()
                
                ScrollView {
                    LazyVStack(spacing: 16) {
                        ForEach(items) { item in
                            TaskRowView(item: item)
                                .onTapGesture {
                                    itemToEdit = item
                                }
                                .contextMenu {
                                    Button(role: .destructive) {
                                        deleteItems(item)
                                    } label: {
                                        Label("Delete", systemImage: "trash")
                                    }
                                }
                        }
                    }
                    .padding()
                }
                .safeAreaInset(edge: .bottom) {
                    Button(action: {
                        addItem()
                    }) {
                        Label("New Task", systemImage: "plus")
                            .font(.headline)
                            .foregroundStyle(.background)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(.primary)
                            .cornerRadius(15)
                            .padding(.horizontal)
                    }
                    .padding(.bottom)
                }
            }
            .navigationTitle("Simple Tasks")
#if os(iOS)
            .navigationBarTitleDisplayMode(.large)
#endif
            .fullScreenCover(item: $itemToEdit) { item in
                EditTaskView(item: item)
            }
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button(action: { showingSettings = true }) {
                        Image(systemName: "gear")
                            .foregroundStyle(.primary)
                    }
                }
            }
            .sheet(isPresented: $showingSettings) {
                SettingsView()
            }
        }
    }

    private func addItem() {
        withAnimation {
            let newItem = Item(title: "")
            modelContext.insert(newItem)
            itemToEdit = newItem
        }
    }

    private func deleteItems(_ item: Item) {
        withAnimation {
            modelContext.delete(item)
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Item.self, inMemory: true)
}
