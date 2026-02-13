import SwiftUI

// MARK: - Color Extensions
extension Color {
    static let primaryBlue = Color("PrimaryBlue")
    static let accentTeal = Color("AccentTeal")
    static let scoreGreen = Color("ScoreGreen")
    static let scoreAmber = Color("ScoreAmber")
    static let scoreRed = Color("ScoreRed")
    static let cardBackground = Color("CardBackground")

    static func scoreColor(for score: Int) -> Color {
        if score >= 70 { return .scoreGreen }
        else if score >= 40 { return .scoreAmber }
        else { return .scoreRed }
    }
}

// MARK: - View Extensions
extension View {
    func cardStyle() -> some View {
        self
            .padding()
            .background(Color.cardBackground)
            .cornerRadius(12)
            .shadow(color: Color.black.opacity(0.06), radius: 8, x: 0, y: 2)
    }

    func primaryButtonStyle() -> some View {
        self
            .font(.headline)
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(Color.accentTeal)
            .cornerRadius(12)
    }

    func secondaryButtonStyle() -> some View {
        self
            .font(.headline)
            .foregroundColor(.accentTeal)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(Color.accentTeal.opacity(0.1))
            .cornerRadius(12)
    }
}

// MARK: - Date Extensions
extension Date {
    var isToday: Bool {
        Calendar.current.isDateInToday(self)
    }

    var isTomorrow: Bool {
        Calendar.current.isDateInTomorrow(self)
    }

    var dayOfMonth: Int {
        Calendar.current.component(.day, from: self)
    }

    var monthYearString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM yyyy"
        return formatter.string(from: self)
    }

    var shortDateString: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        return formatter.string(from: self)
    }

    var relativeString: String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .abbreviated
        return formatter.localizedString(for: self, relativeTo: Date())
    }

    static func daysFromNow(_ days: Int) -> Date {
        Calendar.current.date(byAdding: .day, value: days, to: Date()) ?? Date()
    }

    static func hoursFromNow(_ hours: Int) -> Date {
        Calendar.current.date(byAdding: .hour, value: hours, to: Date()) ?? Date()
    }

    static func minutesAgo(_ minutes: Int) -> Date {
        Calendar.current.date(byAdding: .minute, value: -minutes, to: Date()) ?? Date()
    }

    static func hoursAgo(_ hours: Int) -> Date {
        Calendar.current.date(byAdding: .hour, value: -hours, to: Date()) ?? Date()
    }

    static func daysAgo(_ days: Int) -> Date {
        Calendar.current.date(byAdding: .day, value: -days, to: Date()) ?? Date()
    }
}
