import SwiftUI

struct SettingsView: View {
    @Environment(SecurityManager.self) private var securityManager
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    Toggle("App Lock", isOn: Bindable(securityManager).isAppLockEnabled)
                        .tint(.green)
                } header: {
                    Text("Security")
                } footer: {
                    Text("Secure your tasks with FaceID, TouchID, or your device passcode.")
                }
            }
            .navigationTitle("Settings")
#if os(iOS)
            .navigationBarTitleDisplayMode(.inline)
#endif
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}
