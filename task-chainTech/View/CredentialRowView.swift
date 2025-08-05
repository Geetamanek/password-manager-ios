//
//  CredentialRowView.swift
//  task-chainTech
//
//  Created by Geeta manek on 05/08/25.
//

import SwiftUI

struct CredentialRowView: View {
    var title: String
    var masked: String = "••••••••"

    var body: some View {
        HStack {
            Text(title).font(.headline)
         
            Text(masked)
                .font(.subheadline)
                .foregroundColor(.secondary)
            Spacer()
            Image("ic_forwardArrow")
                .frame(width: 24, height: 24)
        }
        .padding(.vertical, 21)
        .padding(.leading, 25)
        .padding(.trailing, 20)
        .background(.white)
        .cornerRadius(33)
        .overlay(
                            RoundedRectangle(cornerRadius: 33)
                                .stroke(Color(hex: "EDEDED"), lineWidth: 1)
                        )
    }
}

