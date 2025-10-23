//
//  TaskListView.swift
//  MindFlow
//
//  Created by 李华泽 on 2025/10/23.
//
import SwiftUI

struct TaskListView: View {
    @Binding var tasks: [TaskItem]

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            ForEach(tasks.indices, id: \.self) { index in
                TaskRowView(task: $tasks[index]) {
                    tasks.remove(at: index)
                }

                if index < tasks.count - 1 {
                    GradientDivider()
                }
            }

            if tasks.isEmpty {
                Text("暂无任务～")
                    .foregroundColor(.gray)
                    .padding(.top, 20)
                    .frame(maxWidth: .infinity, alignment: .center)
            }
        }
        .animation(.easeInOut, value: tasks.count)
    }
}

