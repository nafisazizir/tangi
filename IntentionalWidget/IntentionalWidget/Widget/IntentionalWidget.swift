import WidgetKit
import SwiftUI

struct IntentionalWidgetProvider: TimelineProvider {
    func placeholder(in context: Context) -> QuoteEntry {
        let quote = QuoteProvider.shared.getQuote(for: Date())
        return QuoteEntry(date: Date(), quote: quote)
    }

    func getSnapshot(in context: Context, completion: @escaping (QuoteEntry) -> Void) {
        let quote = QuoteProvider.shared.getQuote(for: Date())
        let entry = QuoteEntry(date: Date(), quote: quote)
        completion(entry)
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<QuoteEntry>) -> Void) {
        let currentDate = Date()
        let calendar = Calendar.current

        // Get quote for current date
        let quote = QuoteProvider.shared.getQuote(for: currentDate)
        let entry = QuoteEntry(date: currentDate, quote: quote)

        // Calculate next 5am
        var components = calendar.dateComponents([.year, .month, .day], from: currentDate)
        components.hour = 5
        components.minute = 0
        components.second = 0

        var nextUpdate = calendar.date(from: components)!

        // If it's already past 5am today, schedule for 5am tomorrow
        if nextUpdate <= currentDate {
            nextUpdate = calendar.date(byAdding: .day, value: 1, to: nextUpdate)!
        }

        // Create timeline with single entry and update policy
        let timeline = Timeline(entries: [entry], policy: .after(nextUpdate))
        completion(timeline)
    }
}

@main
struct IntentionalWidget: Widget {
    let kind: String = "IntentionalWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: IntentionalWidgetProvider()) { entry in
            IntentionalWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("Intentional Living")
        .description("Daily quotes for intentional living")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}

#Preview(as: .systemSmall) {
    IntentionalWidget()
} timeline: {
    let quote = Quote(id: 1, text: "Work that matters. People you talk to. Mornings that feel like yours.", category: "north_star")
    QuoteEntry(date: Date(), quote: quote)
}

#Preview(as: .systemMedium) {
    IntentionalWidget()
} timeline: {
    let quote = Quote(id: 2, text: "The only thing between you and that life is action.", category: "action")
    QuoteEntry(date: Date(), quote: quote)
}
