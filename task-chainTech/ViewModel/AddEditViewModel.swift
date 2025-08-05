//  AddEditViewModel.swift
//  task-chainTech
//
//  Created by Geeta manek on 05/08/25.
//

import CoreData
import Foundation

final class AddEditViewModel: ObservableObject {
    @Published var accountName: String = ""
    @Published var username: String = ""
    @Published var password: String = ""
    @Published var error: String?

    private let ctx: NSManagedObjectContext
    private var editingId: UUID?

    var isEditing: Bool { editingId != nil }

    init(context: NSManagedObjectContext, editing: CredentialModel? = nil) {
        self.ctx = context
        if let e = editing {
            self.accountName = e.accountName
            self.username = e.username
            self.password = KeychainService.shared.getPassword(for: e.passwordKey) ?? ""
            self.editingId = e.id
        }
    }

    var canSave: Bool {
        !accountName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !username.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !password.isEmpty
    }

    func save() {
        guard canSave else {
            error = "Please fill all fields."
            return
        }

        if let id = editingId {
            
            let req: NSFetchRequest<Credential> = Credential.fetchRequest()
            req.predicate = NSPredicate(format: "id == %@", id as CVarArg)

            guard let obj = try? ctx.fetch(req).first else { return }

            obj.accountName = accountName
            obj.username = username

            if let key = obj.passwordKey {
                _ = KeychainService.shared.savePassword(password, for: key)
            } else {
                let newKey = UUID().uuidString
                obj.passwordKey = newKey
                _ = KeychainService.shared.savePassword(password, for: newKey)
            }

            do {
                try ctx.save()
            } catch {
                self.error = "Failed to save changes. Please try again."
                print("Core Data update error:", error)
            }

        } else {
            
            let obj = Credential(context: ctx)
            obj.id = UUID()
            obj.accountName = accountName
            obj.username = username
            obj.createdAt = Date()

            let key = UUID().uuidString
            obj.passwordKey = key
            _ = KeychainService.shared.savePassword(password, for: key)

            do {
                try ctx.save()
            } catch {
                self.error = "Failed to add account. Please try again."
                print("Core Data create error:", error)
            }
        }
    }
}
