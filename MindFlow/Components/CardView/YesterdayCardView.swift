//
//  YesterdayCardView.swift
//  MindFlow
//
//  Created by 李华泽 on 2025/10/23.
//
import SwiftUI

struct YesterdayCardView: View {
    @Binding var tasks: [TaskItem]
    var backgroundColor: Color = Color.white

    var body: some View {
        CardView(title: "昨日", color: Color.gray, tasks: $tasks, backgroundColor: backgroundColor)
    }
}



