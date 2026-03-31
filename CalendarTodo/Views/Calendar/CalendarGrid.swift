import SwiftUI

struct CalendarGrid: View {
    let displayedMonth: Date
    let selectedDate: Date
    let daysWithTodos: Set<Date>
    let onSelectDate: (Date) -> Void

    private let columns = Array(repeating: GridItem(.flexible(), spacing: 0), count: 7)

    var body: some View {
        LazyVGrid(columns: columns, spacing: 4) {
            // Day-of-week header row
            ForEach(CalendarHelpers.dayOfWeekSymbols, id: \.self) { symbol in
                Text(symbol)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .frame(maxWidth: .infinity)
            }

            // Leading blank cells
            let offset = CalendarHelpers.weekdayOffsetForFirstDay(displayedMonth)
            ForEach(0..<offset, id: \.self) { _ in
                Color.clear.frame(height: 44)
            }

            // Day cells
            let daysCount = CalendarHelpers.daysInMonth(displayedMonth)
            ForEach(1...daysCount, id: \.self) { day in
                let date = CalendarHelpers.dateFor(day: day, in: displayedMonth)
                DayCell(
                    day: day,
                    date: date,
                    isSelected: CalendarHelpers.isSameDay(date, selectedDate),
                    isToday: CalendarHelpers.isSameDay(date, Date()),
                    hasTodos: daysWithTodos.contains(date),
                    onTap: { onSelectDate(date) }
                )
                .frame(height: 44)
            }
        }
        .padding(.horizontal, 8)
    }
}
