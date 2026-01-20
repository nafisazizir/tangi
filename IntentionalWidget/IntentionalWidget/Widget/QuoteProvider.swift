import Foundation

struct Quote: Codable, Hashable {
    let id: Int
    let text: String
    let category: String
}

struct QuotesData: Codable {
    let quotes: [Quote]
}

class QuoteProvider {
    static let shared = QuoteProvider()
    private var quotes: [Quote] = []

    private init() {
        loadQuotes()
    }

    private func loadQuotes() {
        guard let url = Bundle.main.url(forResource: "quotes", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let quotesData = try? JSONDecoder().decode(QuotesData.self, from: data) else {
            print("Failed to load quotes")
            return
        }
        quotes = quotesData.quotes
    }

    func getQuote(for date: Date) -> Quote {
        guard !quotes.isEmpty else {
            return Quote(id: 0, text: "Work that matters.", category: "north_star")
        }

        let calendar = Calendar.current
        let dayOfYear = calendar.ordinality(of: .day, in: .year, for: date) ?? 1
        let index = (dayOfYear - 1) % quotes.count
        return quotes[index]
    }
}
