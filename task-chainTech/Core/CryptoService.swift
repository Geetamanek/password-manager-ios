//
//  CryptoService.swift
//  task-chainTech
//
//  Created by Geeta manek on 05/08/25.
//

import Foundation
import CryptoKit

struct CryptoService {
    static func randomKey32() -> Data {
        var d = Data(count: 32)
        _ = d.withUnsafeMutableBytes { SecRandomCopyBytes(kSecRandomDefault, 32, $0.baseAddress!) }
        return d
    }
}
