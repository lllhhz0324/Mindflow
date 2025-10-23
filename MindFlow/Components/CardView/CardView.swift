
//
//  CardView.swift
//  MindFlow
//
//  Created by 李华泽 on 2025/10/23.
//
import SwiftUI

struct CardView: View {
    let title: String
    let color: Color
    @Binding var tasks: [TaskItem]
    var backgroundColor: Color = Color.white

    var body: some View {
        VStack {
            ZStack(alignment: .topLeading) {
                RoundedRectangle(cornerRadius: 20)
                    .fill(backgroundColor)
                    .frame(width: UIScreen.main.bounds.width * 0.85, height: 300)

                // 标题固定左上角
                Text(title)
                    .font(.system(size: 36, weight: .bold))
                    .foregroundColor(color)
                    .padding(.top, 8)
                    .padding(.leading, 16)

                VStack {
                    Spacer().frame(height: 50) // 占位给标题
                    TaskListView(tasks: $tasks)
                    Spacer()
                }
                .padding(.horizontal, 16)
            }
            .frame(width: UIScreen.main.bounds.width * 0.85)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 10)
            // ✅ 去掉 scaleEffect/offset 等滑动缩放动画
        }
    }
}








 
