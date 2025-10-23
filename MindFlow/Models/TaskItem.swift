//
//  TaskItem.swift
//  MindFlow
//
//  Created by 李华泽 on 2025/10/23.
//
import Foundation

struct TaskItem: Identifiable, Codable, Equatable {
    var id = UUID()
    var title: String
    var isDone: Bool = false
}
