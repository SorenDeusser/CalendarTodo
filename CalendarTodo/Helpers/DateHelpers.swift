import Foundation

struct CalendarHelpers {
    static let calendar = Calendar.current

    static func firstDayOfMonth(_ date: Date) -> Date {
        let components = calendar.dateComponents([.year, .month], from: date)
        return calendar.date(from: components)!
    }

    static func daysInMonth(_ date: Date) -> Int {
        calendar.range(of: .day, in: .month, for: date)!.count
    }

    static func weekdayOffsetForFirstDay(_ date: Date) -> Int {
        let first = firstDayOfMonth(date)
        return (calendar.component(.weekday, from: first) - calendar.firstWeekday + 7) % 7
    }

    static func dateFor(day: Int, in referenceDate: Date) -> Date {
        var components = calendar.dateComponents([.year, .month], from: referenceDate)
        components.day = day
        return calendar.startOfDay(for: calendar.date(from: components)!)
    }

    static func offsetMonth(_ date: Date, by months: Int) -> Date {
        calendar.date(byAdding: .month, value: months, to: date)!
    }

    static func isSameDay(_ a: Date, _ b: Date) -> Bool {
        calendar.isDate(a, inSameDayAs: b)
    }

    static func monthYearString(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM yyyy"
        return formatter.string(from: date)
    }

    static let dayOfWeekSymbols = ["Su", "Mo", "Tu", "We", "Th", "Fr", "Sa"]

    static func datesForWeek(containing date: Date) -> [Date] {
        let weekday = calendar.component(.weekday, from: date)
        let daysFromStart = (weekday - calendar.firstWeekday + 7) % 7
        let weekStart = calendar.date(byAdding: .day, value: -daysFromStart, to: date)!
        return (0..<7).map { calendar.startOfDay(for: calendar.date(byAdding: .day, value: $0, to: weekStart)!) }
    }

    static func offsetWeek(_ date: Date, by weeks: Int) -> Date {
        calendar.date(byAdding: .weekOfYear, value: weeks, to: date)!
    }

    static func offsetDay(_ date: Date, by days: Int) -> Date {
        calendar.date(byAdding: .day, value: days, to: date)!
    }

    static func weekRangeString(_ date: Date) -> String {
        let days = datesForWeek(containing: date)
        guard let first = days.first, let last = days.last else { return "" }
        let startFmt = DateFormatter()
        let endFmt = DateFormatter()
        if calendar.component(.month, from: first) == calendar.component(.month, from: last) {
            startFmt.dateFormat = "MMM d"
            endFmt.dateFormat = "d, yyyy"
        } else {
            startFmt.dateFormat = "MMM d"
            endFmt.dateFormat = "MMM d, yyyy"
        }
        return "\(startFmt.string(from: first)) – \(endFmt.string(from: last))"
    }

    static func fullDayString(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE, MMM d, yyyy"
        return formatter.string(from: date)
    }
}
