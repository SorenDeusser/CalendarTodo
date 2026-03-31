import SwiftUI

struct DailyView: View {
    let selectedDate: Date

    private static let dayOfWeekFormatter: DateFormatter = {
        let f = DateFormatter(); f.dateFormat = "EEEE"; return f
    }()
    private static let dayNumberFormatter: DateFormatter = {
        let f = DateFormatter(); f.dateFormat = "d"; return f
    }()
    private static let monthYearFormatter: DateFormatter = {
        let f = DateFormatter(); f.dateFormat = "MMMM yyyy"; return f
    }()

    var body: some View {
        VStack(spacing: 4) {
            Text(Self.dayOfWeekFormatter.string(from: selectedDate))
                .font(.subheadline)
                .foregroundColor(.secondary)
            Text(Self.dayNumberFormatter.string(from: selectedDate))
                .font(.system(size: 52, weight: .thin))
                .foregroundColor(CalendarHelpers.isSameDay(selectedDate, Date()) ? .accentColor : .primary)
            Text(Self.monthYearFormatter.string(from: selectedDate))
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
    }
}
