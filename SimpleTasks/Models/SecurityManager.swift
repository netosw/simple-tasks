import Foundation
import LocalAuthentication
import SwiftUI

@Observable
class SecurityManager {
    var isAppLockEnabled: Bool {
        didSet {
            UserDefaults.standard.set(isAppLockEnabled, forKey: "isAppLockEnabled")
        }
    }
    
    var isLocked: Bool = false
    
    init() {
        self.isAppLockEnabled = UserDefaults.standard.bool(forKey: "isAppLockEnabled")
        if self.isAppLockEnabled {
            self.isLocked = true
        }
    }
    
    func authenticate() {
        let context = LAContext()
        var error: NSError?
        
        // check if device has auth
        if context.canEvaluatePolicy(.deviceOwnerAuthentication, error: &error) {
            let reason = "Unlock to access your tasks"
            
            context.evaluatePolicy(.deviceOwnerAuthentication, localizedReason: reason) { success, authenticationError in
                DispatchQueue.main.async {
                    if success {
                        self.isLocked = false
                    } else {
                        // Failed to authenticate
                        print("Authentication failed")
                    }
                }
            }
        } else {
            // No biometrics/passcode set
            print("Device does not support authentication")
            self.isLocked = false
        }
    }
    
    func lockApp() {
        if isAppLockEnabled {
            isLocked = true
        }
    }
}
