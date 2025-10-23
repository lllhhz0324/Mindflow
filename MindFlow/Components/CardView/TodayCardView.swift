//
//  TodayCardView.swift
//  MindFlow
//
//  Created by 李华泽 on 2025/10/23.
//
import SwiftUI

struct TodayCardView: View {
    @Binding var tasks: [TaskItem]
    var backgroundColor: Color = Color.white

    var body: some View {
        CardView(title: "今日", color: Color(hex: "65B7DC"), tasks: $tasks, backgroundColor: backgroundColor)
    }
}



