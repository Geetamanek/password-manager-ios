// task_chainTechApp.swift
import SwiftUI

@main
struct task_chainTechApp: App {
    @Environment(\.scenePhase) private var scenePhase
    @StateObject private var persistence = PersistenceController.shared
    @StateObject private var biometric = BiometricService()

    var body: some Scene {
        WindowGroup {
            ZStack {
                HomeView()
                    .environment(\.managedObjectContext, persistence.container.viewContext)
                    .environmentObject(persistence)
                    .blur(radius: biometric.isUnlocked ? 0 : 12)
                    .disabled(!biometric.isUnlocked)

                if !biometric.isUnlocked {
                    Color.black.opacity(0.02).ignoresSafeArea()
                }
            }
            .onChange(of: scenePhase) { _, newPhase in
                switch newPhase {
                case .background, .inactive:
                    biometric.relock()
                case .active:
                    biometric.unlockIfNeeded(reason: "Unlock to access your passwords")
                @unknown default:
                    break
                }
            }
        }
    }
}
