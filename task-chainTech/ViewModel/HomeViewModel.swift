//
//  HomeViewModel.swift
//  task-chainTech
//
//  Created by Geeta manek on 05/08/25.
//

import CoreData
import Foundation

final class HomeViewModel: ObservableObject {
    @Published var items: [CredentialModel] = []
    @Published var selected: CredentialModel?
    @Published var showAdd = false
    @Published var showDetail = false
    @Published var showEdit = false

    private let ctx: NSManagedObjectContext

    init(context: NSManagedObjectContext) {
        self.ctx = context
        fetch()
    }

    func fetch() {
        let req: NSFetchRequest<Credential> = Credential.fetchRequest()
        req.sortDescriptors = [NSSortDescriptor(key: "createdAt", ascending: false)]
        do {
            let list = try ctx.fetch(req)
            self.items = list.compactMap { c in
                guard let id = c.id,
                      let accountName = c.accountName,
                      let username = c.username,
                      let passwordKey = c.passwordKey,
                      let createdAt = c.createdAt
                else { return nil }
                return CredentialModel(id: id,
                                       accountName: accountName,
                                       username: username,
                                       passwordKey: passwordKey,
                                       createdAt: createdAt)
            }
        } catch {
            print("Fetch error:", error)
        }
    }

    func delete(_ model: CredentialModel) {
        let req: NSFetchRequest<Credential> = Credential.fetchRequest()
        req.predicate = NSPredicate(format: "id == %@", model.id as CVarArg)
        if let obj = try? ctx.fetch(req).first {
            if let key = obj.passwordKey { KeychainService.shared.deletePassword(for: key) }
            ctx.delete(obj)
            try? ctx.save()
            fetch()
        }
    }
}
