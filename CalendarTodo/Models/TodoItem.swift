import Foundation

struct TodoItem: Identifiable, Codable {
    let id: UUID
    var title: String
    var date: Date
    var time: Date?
    var notes: String
    var isComplete: Bool

    init(id: UUID = UUID(), title: String, date: Date, time: Date? = nil, notes: String = "", isComplete: Bool = false) {
        self.id = id
        self.title = title
        self.date = Calendar.current.startOfDay(for: date)
        self.time = time
        self.notes = notes
        self.isComplete = isComplete
    }
}
