import Foundation

struct YearProgress {
    static func calculate(for date: Date) -> Double {
        let calendar = Calendar.current
        let dayOfYear = calendar.ordinality(of: .day, in: .year, for: date) ?? 1
        let daysInYear = calendar.range(of: .day, in: .year, for: date)?.count ?? 365
        return Double(dayOfYear) / Double(daysInYear)
    }

    static func formatted(for date: Date) -> String {
        let progress = calculate(for: date)
        let percentage = Int(progress * 100)
        return "\(percentage)%"
    }

    static func progressBar(for date: Date, width: Int = 30) -> String {
        let progress = calculate(for: date)
        let filledCount = Int(Double(width) * progress)
        let emptyCount = width - filledCount

        let filled = String(repeating: "█", count: filledCount)
        let empty = String(repeating: "░", count: emptyCount)

        return "\(filled)\(empty) \(formatted(for: date))"
    }
}
