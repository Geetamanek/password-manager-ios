//
//  task_chainTechApp.swift
//  task-chainTech
//
//  Created by Geeta manek on 05/08/25.
//

import SwiftUI

@main
struct task_chainTechApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
