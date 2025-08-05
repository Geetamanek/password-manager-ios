//
//  CredentialModel.swift
//  task-chainTech
//
//  Created by Geeta manek on 05/08/25.
//

import Foundation

struct CredentialModel: Identifiable, Equatable {
    var id: UUID = UUID()
    var accountName: String
    var username: String
    var passwordKey: String 
    var createdAt: Date = Date()
    var updatedAt: Date = Date()
}
