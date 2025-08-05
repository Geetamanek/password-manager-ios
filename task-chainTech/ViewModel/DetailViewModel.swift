//
//  DetailViewModel.swift
//  task-chainTech
//
//  Created by Geeta manek on 05/08/25.
//

import Foundation

final class DetailViewModel: ObservableObject {
    @Published var item: CredentialModel
    @Published var revealed = false
    @Published var password: String = ""

    init(item: CredentialModel) {
        self.item = item
        self.password = KeychainService.shared.getPassword(for: item.passwordKey) ?? ""
    }

    var masked: String {
        String(repeating: "•", count: max(8, password.count))
    }
}
