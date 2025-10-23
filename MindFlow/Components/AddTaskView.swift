//
//  AddTaskView.swift
//  MindFlow
//
//  Created by 李华泽 on 2025/10/23.
//
import SwiftUI

struct AddTaskView: View {
    @Binding var tasks: [TaskItem]
    @State private var newTask: String = ""
    @FocusState private var isFocused: Bool

    var body: some View {
        HStack {
            TextField("新增任务...", text: $newTask)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .focused($isFocused)
                .submitLabel(.done)
                .onSubmit {
                    addTask()
                }

            Button(action: {
                addTask()
            }) {
                Text("新增")
                    .fontWeight(.semibold)
                    .padding(.vertical, 10)
                    .padding(.horizontal, 16)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
        }
        .padding()
        .background(Color(UIColor.systemGray6))
        .cornerRadius(15)
        .padding(.horizontal)
        .padding(.bottom, 10)
    }

    private func addTask() {
        guard !newTask.isEmpty else { return }
        tasks.append(TaskItem(title: newTask))
        saveTasks()
        newTask = ""
    }

    private func saveTasks() {
        if let encoded = try? JSONEncoder().encode(tasks) {
            UserDefaults.standard.set(encoded, forKey: "todayTasks")
        }
    }
}

