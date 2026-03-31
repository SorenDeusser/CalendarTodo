import SwiftUI

enum CalendarViewMode {
    case monthly, weekly, daily
}

struct CalendarView: View {
    @EnvironmentObject var store: TodoStore
    @State private var displayedMonth: Date = Calendar.current.startOfDay(for: Date())
    @State private var viewMode: CalendarViewMode = .monthly

    private var daysWithTodos: Set<Date> {
        Set(store.todos.map { $0.date })
    }

    private var headerTitle: String {
        switch viewMode {
        case .monthly: return CalendarHelpers.monthYearString(displayedMonth)
        case .weekly:  return CalendarHelpers.weekRangeString(store.selectedDate)
        case .daily:   return CalendarHelpers.fullDayString(store.selectedDate)
        }
    }

    private func navigatePrevious() {
        switch viewMode {
        case .monthly: displayedMonth = CalendarHelpers.offsetMonth(displayedMonth, by: -1)
        case .weekly:  store.selectedDate = CalendarHelpers.offsetWeek(store.selectedDate, by: -1)
        case .daily:   store.selectedDate = CalendarHelpers.offsetDay(store.selectedDate, by: -1)
        }
    }

    private func navigateNext() {
        switch viewMode {
        case .monthly: displayedMonth = CalendarHelpers.offsetMonth(displayedMonth, by: 1)
        case .weekly:  store.selectedDate = CalendarHelpers.offsetWeek(store.selectedDate, by: 1)
        case .daily:   store.selectedDate = CalendarHelpers.offsetDay(store.selectedDate, by: 1)
        }
    }

    var body: some View {
        VStack(spacing: 8) {
            CalendarHeader(
                titleText: headerTitle,
                viewMode: $viewMode,
                onPrevious: navigatePrevious,
                onNext: navigateNext
            )

            switch viewMode {
            case .monthly:
                CalendarGrid(
                    displayedMonth: displayedMonth,
                    selectedDate: store.selectedDate,
                    daysWithTodos: daysWithTodos,
                    onSelectDate: { store.selectedDate = $0 }
                )
            case .weekly:
                WeeklyView(
                    selectedDate: store.selectedDate,
                    daysWithTodos: daysWithTodos,
                    onSelectDate: { store.selectedDate = $0 }
                )
            case .daily:
                DailyView(selectedDate: store.selectedDate)
            }

            Spacer(minLength: 0)
        }
        .padding(.top, 8)
    }
}
