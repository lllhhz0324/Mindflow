//
//  TomorrowCardView.swift
//  MindFlow
//
//  Created by 李华泽 on 2025/10/23.
//
import SwiftUI

struct TomorrowCardView: View {
    @Binding var tasks: [TaskItem]
    var backgroundColor: Color = Color.white

    var body: some View {
        CardView(title: "明日", color: Color.orange, tasks: $tasks, backgroundColor: backgroundColor)
    }
}



