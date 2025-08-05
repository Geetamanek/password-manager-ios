//
//  PrimaryButtonStyle.swift
//  task-chainTech
//
//  Created by Geeta manek on 05/08/25.
//

import SwiftUI

struct PrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .frame(maxWidth: .infinity, minHeight: 44)
            .font(.system(.headline, design: .rounded))
            .background(Color(hex: "2C2C2C"))
            .foregroundColor(.white)
            .cornerRadius(22)
            .shadow(radius: 2, y: 1)
    }
}
