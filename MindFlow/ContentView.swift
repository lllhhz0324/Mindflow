//
//  ContentView.swift
//  MindFlow
//
//  Created by 李华泽 on 2025/10/4.
//
import SwiftUI

struct ContentView: View {
    @State private var tasksToday: [TaskItem] = []
    @State private var tasksYesterday: [TaskItem] = []
    @State private var tasksTomorrow: [TaskItem] = []

    @State private var selectedTab = 1
    @FocusState private var isFocused: Bool

    var body: some View {
        ZStack {
            Color(hex: "F1F3F4").ignoresSafeArea()

            VStack {
                GreetingView()

                TabView(selection: $selectedTab) {
                    ForEach(0..<3) { index in
                        GeometryReader { proxy in
                            let midX = proxy.frame(in: .global).midX
                            let screenMid = UIScreen.main.bounds.width / 2
                            let scale = max(0.9, 1 - abs(midX - screenMid) / 500)
                            let bgColor = backgroundColor(for: index, midX: midX, screenMid: screenMid)

                            CardByIndex(index: index, backgroundColor: bgColor)
                                .scaleEffect(scale)
                                .shadow(color: .gray.opacity(Double(scale - 0.85) * 2), radius: 5, x: 0, y: 5)
                                .animation(.easeInOut(duration: 0.3), value: scale)
                        }
                        .padding(.vertical, 20)
                    }
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
                .frame(height: 350)

                Spacer()

                AddTaskView(tasks: $tasksToday)
                    .focused($isFocused)
            }
            .onTapGesture {
                isFocused = false
            }
        }
        .onAppear {
            loadTasks()
        }
    }

    // 背景渐变计算
    private func backgroundColor(for index: Int, midX: CGFloat, screenMid: CGFloat) -> Color {
        let distance = abs(midX - screenMid)
        let ratio = min(distance / 200, 1)
        switch index {
        case 0: return Color.gray.opacity(0.2 + 0.8 * ratio)
        case 1: return Color.white.opacity(1 - 0.3 * ratio)
        default: return Color.orange.opacity(0.3 + 0.7 * ratio)
        }
    }

    @ViewBuilder
    private func CardByIndex(index: Int, backgroundColor: Color) -> some View {
        switch index {
        case 0: YesterdayCardView(tasks: $tasksYesterday, backgroundColor: backgroundColor)
        case 1: TodayCardView(tasks: $tasksToday, backgroundColor: backgroundColor)
        default: TomorrowCardView(tasks: $tasksTomorrow, backgroundColor: backgroundColor)
        }
    }

    private func loadTasks() {
        if let saved = UserDefaults.standard.data(forKey: "todayTasks"),
           let decoded = try? JSONDecoder().decode([TaskItem].self, from: saved) {
            tasksToday = decoded
        }
    }
}

