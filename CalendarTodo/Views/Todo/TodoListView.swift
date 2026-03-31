import SwiftUI

struct TodoListView: View {
    @EnvironmentObject var store: TodoStore
    @State private var isAdding = false
    @State private var newTitle = ""
    @State private var editingTodoId: UUID?
    @State private var editingTitle = ""
    @State private var selectedTodo: TodoItem?
    @FocusState private var addFocused: Bool
    @FocusState private var editFocused: Bool

    private var dateLabel: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: store.selectedDate)
    }

    private func commitNewTodo() {
        let trimmed = newTitle.trimmingCharacters(in: .whitespaces)
        if !trimmed.isEmpty {
            store.add(TodoItem(title: trimmed, date: store.selectedDate))
        }
        newTitle = ""
        isAdding = false
    }

    private func startEditing(_ todo: TodoItem) {
        editingTodoId = todo.id
        editingTitle = todo.title
        editFocused = true
    }

    private func commitEdit() {
        guard let id = editingTodoId,
              var todo = store.todos.first(where: { $0.id == id }) else {
            editingTodoId = nil
            return
        }
        let trimmed = editingTitle.trimmingCharacters(in: .whitespaces)
        if !trimmed.isEmpty {
            todo.title = trimmed
            store.update(todo)
        }
        editingTodoId = nil
        editingTitle = ""
    }

    private func commitEditAndOpenInfo(for todo: TodoItem) {
        // Save any in-progress title change before opening the sheet
        guard let id = editingTodoId, id == todo.id,
              var updated = store.todos.first(where: { $0.id == id }) else { return }
        let trimmed = editingTitle.trimmingCharacters(in: .whitespaces)
        if !trimmed.isEmpty { updated.title = trimmed; store.update(updated) }
        editingTodoId = nil
        editingTitle = ""
        editFocused = false
        selectedTodo = store.todos.first(where: { $0.id == todo.id })
    }

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text(dateLabel)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                Spacer()
                Button {
                    editingTodoId = nil
                    editFocused = false
                    isAdding = true
                    addFocused = true
                } label: {
                    Image(systemName: "plus.circle.fill")
                        .font(.system(size: 24))
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 10)

            Divider()

            let todos = store.todosForSelectedDate

            if todos.isEmpty && !isAdding {
                Spacer()
                Text("No tasks for this day")
                    .foregroundColor(.secondary)
                    .font(.subheadline)
                Spacer()
            } else {
                List {
                    ForEach(todos) { todo in
                        if editingTodoId == todo.id {
                            // Editing row
                            HStack(spacing: 12) {
                                Button { store.toggleComplete(todo.id) } label: {
                                    Image(systemName: todo.isComplete ? "checkmark.circle.fill" : "circle")
                                        .font(.system(size: 22))
                                        .foregroundColor(todo.isComplete ? .accentColor : .secondary)
                                }
                                .buttonStyle(.plain)

                                TextField("", text: $editingTitle)
                                    .focused($editFocused)
                                    .submitLabel(.done)
                                    .onSubmit { commitEdit() }

                                Spacer()

                                Button {
                                    commitEditAndOpenInfo(for: todo)
                                } label: {
                                    Image(systemName: "info.circle")
                                        .font(.system(size: 18))
                                        .foregroundColor(.secondary)
                                }
                                .buttonStyle(.plain)
                            }
                            .padding(.vertical, 4)
                        } else {
                            // Display row
                            TodoRow(todo: todo, onToggle: { store.toggleComplete(todo.id) })
                                .onTapGesture { startEditing(todo) }
                        }
                    }
                    .onDelete { offsets in
                        store.delete(at: offsets, from: todos)
                    }

                    if isAdding {
                        HStack(spacing: 12) {
                            Image(systemName: "circle")
                                .font(.system(size: 22))
                                .foregroundColor(.secondary)
                            TextField("New ToDo", text: $newTitle)
                                .focused($addFocused)
                                .submitLabel(.done)
                                .onSubmit { commitNewTodo() }
                            Spacer()
                            Button {
                                let title = newTitle.trimmingCharacters(in: .whitespaces)
                                let todo = TodoItem(title: title.isEmpty ? "New ToDo" : title, date: store.selectedDate)
                                store.add(todo)
                                newTitle = ""
                                isAdding = false
                                addFocused = false
                                selectedTodo = todo
                            } label: {
                                Image(systemName: "info.circle")
                                    .font(.system(size: 18))
                                    .foregroundColor(.secondary)
                            }
                            .buttonStyle(.plain)
                        }
                        .padding(.vertical, 4)
                    }
                }
                .listStyle(.plain)
                .animation(.easeInOut, value: store.selectedDate)
                .onChange(of: editFocused) { focused in
                    if !focused && editingTodoId != nil { commitEdit() }
                }
                .onChange(of: addFocused) { focused in
                    if !focused && isAdding { commitNewTodo() }
                }
            }
        }
        .sheet(item: $selectedTodo) { todo in
            TodoDetailView(todo: todo)
        }
    }
}
