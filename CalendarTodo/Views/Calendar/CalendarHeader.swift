import SwiftUI

struct CalendarHeader: View {
    let titleText: String
    @Binding var viewMode: CalendarViewMode
    let onPrevious: () -> Void
    let onNext: () -> Void

    var body: some View {
        HStack {
            Button(action: onPrevious) {
                Image(systemName: "chevron.left")
                    .font(.system(size: 16, weight: .semibold))
                    .padding(8)
            }
            Spacer()
            Menu {
                Picker("View", selection: $viewMode) {
                    Text("Monthly").tag(CalendarViewMode.monthly)
                    Text("Weekly").tag(CalendarViewMode.weekly)
                    Text("Daily").tag(CalendarViewMode.daily)
                }
            } label: {
                HStack(spacing: 4) {
                    Text(titleText)
                        .font(.headline)
                    Image(systemName: "chevron.down")
                        .font(.caption.weight(.semibold))
                }
                .foregroundColor(.primary)
            }
            Spacer()
            Button(action: onNext) {
                Image(systemName: "chevron.right")
                    .font(.system(size: 16, weight: .semibold))
                    .padding(8)
            }
        }
        .padding(.horizontal, 8)
    }
}
