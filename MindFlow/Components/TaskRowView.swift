//
//  TaskRowView.swift
//  MindFlow
//
//  Created by 李华泽 on 2025/10/23.
//
import SwiftUI

struct TaskRowView: View {
    @Binding var task: TaskItem
    var onDelete: (() -> Void)? = nil

    var body: some View {
        Text(task.title)
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .onLongPressGesture {
                withAnimation(.easeInOut) {
                    onDelete?()
                }
            }
    }
}

