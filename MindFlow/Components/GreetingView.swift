//
//  GreetingView.swift
//  MindFlow
//
//  Created by 李华泽 on 2025/10/23.
//
import SwiftUI

struct GreetingView: View {
    private var greeting: String {
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour {
        case 5..<11:
            return "早上好"
        case 11..<15:
            return "中午好"
        case 15..<18:
            return "下午好"
        case 18..<24:
            return "晚上好"
        default:
            return "深夜了～"
        }
    }

    var body: some View {
        Text(greeting)
            .font(.system(size: 26, weight: .bold))
            .padding(.top, 40)
    }
}

