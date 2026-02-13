# SimpleTasks

A feature-rich task management app built with SwiftUI. Organize, edit, and manage your daily tasks with an intuitive interface.

## Features

- **Task Management**: Create, edit, and delete tasks with ease
- **Rich Text Editing**: Format your task descriptions with rich text support
- **Security**: Password-protected app with optional lock functionality
- **Settings**: Customize your experience with built-in settings
- **Beautiful UI**: Glass morphism design with smooth animations
- **Responsive Design**: Works seamlessly across different device sizes

## Project Structure

```
SimpleTasks/
├── Components/
│   └── GlassView.swift          # Reusable glass morphism component
├── Models/
│   ├── Item.swift               # Task data model
│   └── SecurityManager.swift     # Password and security handling
├── Views/
│   ├── ContentView.swift         # Main app view
│   ├── EditTaskView.swift        # Task editing interface
│   ├── LockView.swift            # Password lock screen
│   ├── RichTextEditor.swift      # Rich text formatting editor
│   ├── SettingsView.swift        # App settings
│   ├── TaskRowView.swift         # Individual task row component
│   └── BackgroundView.swift      # Background styling
└── SimpleTasksApp.swift          # App entry point
```

## Getting Started

1. Clone the repository
2. Open `SimpleTasks.xcodeproj` in Xcode
3. Build and run on your preferred device or simulator

## Requirements

- iOS 14.0+
- Xcode 12.0+
- Swift 5.3+

## License

This project is open source and available under the MIT License.
