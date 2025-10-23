//
//  GradientDivider.swift
//  MindFlow
//
//  Created by 李华泽 on 2025/10/23.
//
import SwiftUI

struct GradientDivider: View {
    var body: some View {
        Capsule()
            .fill(
                LinearGradient(
                    gradient: Gradient(stops: [
                        .init(color: Color.gray.opacity(0.1), location: 0),
                        .init(color: Color.gray.opacity(0.4), location: 0.5),
                        .init(color: Color.gray.opacity(0.1), location: 1)
                    ]),
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .frame(height: 2)
    }
}


