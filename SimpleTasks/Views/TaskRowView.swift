import SwiftUI

struct TaskRowView: View {
    let item: Item
    
    // We pass a binding or closure for toggling completion if we want to handle it in parent,
    // but usually in SwiftData/CoreData we can just modify the object if it's observed.
    // However, @Bindable is better for iOS 17+.
    // For simplicity, we'll just read it here and expect the parent to be observing queries.
    // Actually, to toggle, we might need to be able to bind to it.
    
    var body: some View {
        HStack {
            Image(systemName: item.isCompleted ? "checkmark.circle.fill" : "circle")
                .font(.title2)
                .foregroundColor(.primary)
                .onTapGesture {
                    withAnimation {
                        item.isCompleted.toggle()
                    }
                }
            
            VStack(alignment: .leading) {
                Text(item.title)
                    .font(.headline)
                    .strikethrough(item.isCompleted)
                    .foregroundColor(item.isCompleted ? .secondary : .primary)
                
                Text(item.dueDate.formatted(date: .abbreviated, time: .shortened))
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            // Priority Indicator
            Circle()
                .fill(colorForPriority(item.priority))
                .frame(width: 10, height: 10)
        }
        .padding()
        .glass()
    }
    
    func colorForPriority(_ priority: Priority) -> Color {
        switch priority {
        case .high: return .red
        case .medium: return .orange
        case .low: return .blue
        }
    }
}
