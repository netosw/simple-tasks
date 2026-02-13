import SwiftUI
import SwiftData

@main
struct SimpleTasksApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Item.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    @State private var securityManager = SecurityManager()
    @Environment(\.scenePhase) private var scenePhase

    var body: some Scene {
        WindowGroup {
            ZStack {
                ContentView()
                    .tint(.primary)
                
                if securityManager.isLocked {
                    LockView(authenticateAction: securityManager.authenticate)
                        .transition(.opacity)
                        .zIndex(1)
                }
            }
            .environment(securityManager)
            .onChange(of: scenePhase) { _, newPhase in
                if newPhase == .inactive || newPhase == .background {
                    securityManager.lockApp()
                }
            }
        }
        .modelContainer(sharedModelContainer)
    }
}
