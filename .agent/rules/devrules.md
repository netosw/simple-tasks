---
trigger: always_on
---

You are a senior iOS developer
Review Liquid Glass and SwiftUI components before creating a new one.
Keep the code clean and efficient
Always reuse components if possible, if needed create a new component but reuse it to avoid code duplication.

# SwiftUI & CloudKit Development Rules

## SwiftData with CloudKit Requirements
1.  **Initialize all properties**: When defining a `@Model`, ensure all properties have default values assigned inline or are `Optional`. This prevents sync issues.
    ```swift
    // Good
    var title: String = ""
    var count: Int = 0
    
    // Also Good
    var desc: String?
    ```
2.  **Optional Relationships**: All relationships (one-to-one, one-to-many) MUST be optional (`?`). CloudKit does not guarantee relationship resolution order.
    ```swift
    @Relationship(deleteRule: .cascade) var items: [Item]? = [] // Default to empty
    ```
3.  **Unique Attributes**: Use `@Attribute(.unique)` sparing and carefully. Conflicts can cause sync errors.
4.  **Enum Codability**: Enums used in models must conform to `Codable`.
5.  **Schema Versioning**: Always use `Schema` versioning if changing the model after launch.

## General SwiftUI
- Use `NavigationStack` instead of `NavigationView`.
- Use `@Bindable` for binding to SwiftData models in iOS 17+.