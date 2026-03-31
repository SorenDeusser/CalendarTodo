import SwiftUI

struct DayCell: View {
    let day: Int
    let date: Date
    let isSelected: Bool
    let isToday: Bool
    let hasTodos: Bool
    let onTap: () -> Void

    var body: some View {
        VStack(spacing: 2) {
            Text("\(day)")
                .font(.system(size: 15, weight: isSelected ? .bold : .regular))
                .foregroundColor(textColor)
                .frame(width: 32, height: 32)
                .background(
                    Circle()
                        .fill(isSelected ? Color.accentColor : Color.clear)
                )
            Circle()
                .fill(isSelected ? Color.white : Color.accentColor)
                .frame(width: 5, height: 5)
                .opacity(hasTodos ? 1 : 0)
        }
        .contentShape(Rectangle())
        .onTapGesture { onTap() }
    }

    private var textColor: Color {
        if isSelected { return .white }
        if isToday { return .accentColor }
        return .primary
    }
}
