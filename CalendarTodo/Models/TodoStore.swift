import Foundation
import Combine

final class TodoStore: ObservableObject {
    @Published var todos: [TodoItem] = []
    @Published var selectedDate: Date = Calendar.current.startOfDay(for: Date())

    private let persistenceKey = "calendarTodo.todos"

    init() {
        load()
    }

    var todosForSelectedDate: [TodoItem] {
        todos.filter { $0.date == selectedDate }
    }

    func add(_ todo: TodoItem) {
        todos.append(todo)
        save()
    }

    func toggleComplete(_ id: UUID) {
        if let index = todos.firstIndex(where: { $0.id == id }) {
            todos[index].isComplete.toggle()
            save()
        }
    }

    func update(_ todo: TodoItem) {
        guard let index = todos.firstIndex(where: { $0.id == todo.id }) else { return }
        var updated = todo
        updated.date = Calendar.current.startOfDay(for: todo.date)
        todos[index] = updated
        save()
    }

    func delete(at offsets: IndexSet, from items: [TodoItem]) {
        let idsToDelete = Set(offsets.map { items[$0].id })
        todos.removeAll { idsToDelete.contains($0.id) }
        save()
    }

    private func save() {
        if let encoded = try? JSONEncoder().encode(todos) {
            UserDefaults.standard.set(encoded, forKey: persistenceKey)
        }
    }

    private func load() {
        guard let data = UserDefaults.standard.data(forKey: persistenceKey),
              let decoded = try? JSONDecoder().decode([TodoItem].self, from: data) else { return }
        todos = decoded
    }
}
