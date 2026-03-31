import SwiftUI

struct TodoDetailView: View {
    @EnvironmentObject var store: TodoStore
    @Environment(\.dismiss) private var dismiss

    @State private var todo: TodoItem
    @State private var hasTime: Bool

    init(todo: TodoItem) {
        _todo = State(initialValue: todo)
        _hasTime = State(initialValue: todo.time != nil)
    }

    var body: some View {
        NavigationView {
            Form {
                Section {
                    TextField("Title", text: $todo.title)
                }

                Section {
                    DatePicker("Date", selection: $todo.date, displayedComponents: .date)

                    Toggle("Time", isOn: $hasTime)

                    if hasTime {
                        DatePicker(
                            "Time",
                            selection: Binding(
                                get: { todo.time ?? Date() },
                                set: { todo.time = $0 }
                            ),
                            displayedComponents: .hourAndMinute
                        )
                    }
                }

                Section("Notes") {
                    TextEditor(text: $todo.notes)
                        .frame(minHeight: 80)
                }
            }
            .navigationTitle("Details")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") {
                        if !hasTime { todo.time = nil }
                        store.update(todo)
                        dismiss()
                    }
                }
            }
            .onChange(of: hasTime) { enabled in
                if enabled && todo.time == nil { todo.time = Date() }
                if !enabled { todo.time = nil }
            }
        }
    }
}
