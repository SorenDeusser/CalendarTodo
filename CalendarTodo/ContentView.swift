//
//  ContentView.swift
//  CalendarTodo
//
//  Created by Sören on 17.03.26.
//

import SwiftUI

struct ContentView: View {
    @State private var splitFraction: CGFloat = 0.5

    var body: some View {
        GeometryReader { geometry in
            let totalHeight = geometry.size.height

            VStack(spacing: 0) {
                CalendarView()
                    .frame(height: totalHeight * splitFraction)

                // Drag handle
                ZStack {
                    Rectangle()
                        .fill(Color(UIColor.systemBackground))
                        .frame(height: 20)
                    RoundedRectangle(cornerRadius: 2.5)
                        .fill(Color(UIColor.systemGray3))
                        .frame(width: 40, height: 5)
                }
                .gesture(
                    DragGesture(minimumDistance: 0, coordinateSpace: .named("splitView"))
                        .onChanged { value in
                            splitFraction = min(max(value.location.y / totalHeight, 0.2), 0.8)
                        }
                )

                TodoListView()
                    .frame(maxHeight: .infinity)
            }
        }
        .coordinateSpace(name: "splitView")
        .ignoresSafeArea(.keyboard)
    }
}

#Preview {
    ContentView()
        .environmentObject(TodoStore())
}
