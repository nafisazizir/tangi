import SwiftUI

struct MediumWidgetView: View {
    let quote: Quote
    let date: Date

    var body: some View {
        ZStack {
            Color(hex: "0a0a0a")

            VStack(alignment: .leading, spacing: 0) {
                // Quote text - takes up most space
                Text(quote.text)
                    .font(.system(size: 15, design: .monospaced))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.leading)
                    .lineSpacing(6) // 1.4 line height
                    .frame(maxWidth: .infinity, alignment: .leading)

                Spacer()

                // Year progress bar at bottom
                Text(YearProgress.progressBar(for: date, width: 30))
                    .font(.system(size: 11, design: .monospaced))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .padding(16)
        }
    }
}
