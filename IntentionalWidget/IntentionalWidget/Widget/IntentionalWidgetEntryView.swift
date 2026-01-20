import SwiftUI
import WidgetKit

struct IntentionalWidgetEntryView: View {
    let entry: QuoteEntry
    @Environment(\.widgetFamily) var widgetFamily

    var body: some View {
        switch widgetFamily {
        case .systemSmall:
            SmallWidgetView(quote: entry.quote)
        case .systemMedium:
            MediumWidgetView(quote: entry.quote, date: entry.date)
        default:
            SmallWidgetView(quote: entry.quote)
        }
    }
}

struct QuoteEntry: TimelineEntry {
    let date: Date
    let quote: Quote
}
