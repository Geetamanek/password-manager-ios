import CoreData
import Foundation

final class PersistenceController: ObservableObject {
    static let shared = PersistenceController()

    let container: NSPersistentContainer

    private init(inMemory: Bool = false) {
        container = NSPersistentContainer(name: "task_chainTech") // must match .xcdatamodeld
        if inMemory {
            container.persistentStoreDescriptions.first?.url = URL(fileURLWithPath: "/dev/null")
        }
        container.loadPersistentStores { _, error in
            if let error = error as NSError? {
                fatalError("Unresolved Core Data error \(error), \(error.userInfo)")
            }
        }
        container.viewContext.automaticallyMergesChangesFromParent = true
        container.viewContext.mergePolicy = NSMergeByPropertyObjectTrumpMergePolicy
    }
}

extension PersistenceController {
    static let preview: PersistenceController = {
        let pc = PersistenceController(inMemory: true)
        let ctx = pc.container.viewContext

        for i in 1...3 {
            let c = Credential(context: ctx)
            c.id = UUID()
            c.accountName = "Demo \(i)"
            c.username = "user\(i)@mail.com"
            c.passwordKey = UUID().uuidString
            c.createdAt = Date()
        }

        do { try ctx.save() } catch {
            assertionFailure("Preview save failed: \(error)")
        }
        return pc
    }()
}
