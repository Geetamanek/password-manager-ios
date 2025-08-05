//
//  PasswordStrengthBar.swift
//  task-chainTech
//
//  Created by Geeta manek on 05/08/25.
//

import SwiftUI

enum PasswordStrength: Int { case veryWeak = 1, weak, medium, strong, veryStrong }

func evaluateStrength(_ pwd: String) -> PasswordStrength {
    var score = 0
    if pwd.count >= 8 { score += 1 }
    if pwd.rangeOfCharacter(from: .uppercaseLetters) != nil { score += 1 }
    if pwd.rangeOfCharacter(from: .decimalDigits) != nil { score += 1 }
    if pwd.rangeOfCharacter(from: CharacterSet(charactersIn: "!@#$%^&*()_+-=[]{}|;:,.<>/?")) != nil { score += 1 }
    if pwd.count >= 12 { score += 1 }
    return PasswordStrength(rawValue: max(1, min(5, score)))!
}

struct PasswordStrengthBar: View {
    var password: String
    private var strength: PasswordStrength { evaluateStrength(password) }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 6) {
                ForEach(0..<5) { i in
                    RoundedRectangle(cornerRadius: 4)
                        .frame(height: 6)
                        .opacity(i < strength.rawValue ? 1 : 0.2)
                }
            }
            Text(label)
                .font(.caption)
                .foregroundColor(.secondary)
        }
    }

    private var label: String {
        switch strength {
        case .veryWeak: return "Very Weak"
        case .weak: return "Weak"
        case .medium: return "Medium"
        case .strong: return "Strong"
        case .veryStrong: return "Very Strong"
        }
    }
}
