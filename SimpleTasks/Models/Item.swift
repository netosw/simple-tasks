import Foundation
import SwiftData

@Model
final class Item {
    var title: String = ""
    var notes: String = ""
    var dueDate: Date = Calendar.current.startOfDay(for: Date())
    var priority: Priority = Priority.medium
    var isCompleted: Bool = false
    var createdAt: Date = Date()
    
    init(title: String, notes: String = "", dueDate: Date = Calendar.current.startOfDay(for: Date()), priority: Priority = Priority.medium, isCompleted: Bool = false) {
        self.title = title
        self.notes = notes
        self.dueDate = dueDate
        self.priority = priority
        self.isCompleted = isCompleted
        self.createdAt = Date()
    }
}

enum Priority: String, Codable, CaseIterable, Identifiable {
    case high = "High"
    case medium = "Medium"
    case low = "Low"
    
    var id: String { rawValue }
}

// Make Bool comparable so we can sort by isCompleted
extension Bool: Comparable {
    public static func < (lhs: Bool, rhs: Bool) -> Bool {
        // false (0) < true (1)
        return !lhs && rhs
    }
}
