//
//  CalendarTodoApp.swift
//  CalendarTodo
//
//  Created by Sören on 17.03.26.
//

import SwiftUI

@main
struct CalendarTodoApp: App {
    @StateObject private var store = TodoStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)
        }
    }
}
