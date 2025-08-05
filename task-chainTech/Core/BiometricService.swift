//
//  BiometricService.swift
//  task-chainTech
//
//  Created by Geeta manek on 05/08/25.
//

import LocalAuthentication
import SwiftUI

final class BiometricService: ObservableObject {
    @Published var isUnlocked = false
    @Published var errorMessage: String?

    private var isAuthenticating = false
    private var lastUnlockAt: Date?
    private let lockTimeout: TimeInterval = 60 * 5

    init() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) { [weak self] in
            self?.unlockIfNeeded(reason: "Unlock to access your passwords")
        }
    }

    func shouldLock() -> Bool {
        guard let last = lastUnlockAt else { return true }
        if lockTimeout <= 0 { return !isUnlocked }
        return Date().timeIntervalSince(last) > lockTimeout
    }

    func unlockIfNeeded(reason: String) {
        if isUnlocked && !shouldLock() { return }
        if isAuthenticating { return }
        unlock(reason: reason)
    }

    private func unlock(reason: String) {
        isAuthenticating = true
        let context = LAContext()
        var err: NSError?

        let canBio = context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &err)
        let canDevice = context.canEvaluatePolicy(.deviceOwnerAuthentication, error: &err)

        let policy: LAPolicy? = canBio ? .deviceOwnerAuthenticationWithBiometrics : (canDevice ? .deviceOwnerAuthentication : nil)

        guard let p = policy else {
            DispatchQueue.main.async {
                self.errorMessage = "Biometrics/Passcode not available."
                self.isUnlocked = true // or false to block on unsupported devices
                self.isAuthenticating = false
                self.lastUnlockAt = Date()
            }
            return
        }

        context.evaluatePolicy(p, localizedReason: reason) { ok, _ in
            DispatchQueue.main.async {
                self.isUnlocked = ok
                self.isAuthenticating = false
                if ok { self.lastUnlockAt = Date() }
            }
        }
    }

    func relock() {
        isUnlocked = false
    }
}
