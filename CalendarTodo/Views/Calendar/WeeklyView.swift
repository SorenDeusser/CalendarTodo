import SwiftUI

struct WeeklyView: View {
    let selectedDate: Date
    let daysWithTodos: Set<Date>
    let onSelectDate: (Date) -> Void

    private var weekDates: [Date] {
        CalendarHelpers.datesForWeek(containing: selectedDate)
    }

    var body: some View {
        HStack(spacing: 0) {
            ForEach(Array(zip(CalendarHelpers.dayOfWeekSymbols, weekDates)), id: \.1) { symbol, date in
                VStack(spacing: 2) {
                    Text(symbol)
                        .font(.caption)
                        .foregroundColor(.secondary)
                    DayCell(
                        day: Calendar.current.component(.day, from: date),
                        date: date,
                        isSelected: CalendarHelpers.isSameDay(date, selectedDate),
                        isToday: CalendarHelpers.isSameDay(date, Date()),
                        hasTodos: daysWithTodos.contains(date),
                        onTap: { onSelectDate(date) }
                    )
                }
                .frame(maxWidth: .infinity)
            }
        }
        .padding(.horizontal, 8)
    }
}
