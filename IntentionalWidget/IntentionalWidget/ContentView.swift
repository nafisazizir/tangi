import SwiftUI

struct ContentView: View {
    @State private var currentQuote: Quote
    @State private var currentDate = Date()

    init() {
        let quote = QuoteProvider.shared.getQuote(for: Date())
        _currentQuote = State(initialValue: quote)
    }

    var body: some View {
        ZStack {
            Color(hex: "0a0a0a")
                .ignoresSafeArea()

            VStack(spacing: 30) {
                // Quote display
                VStack(alignment: .leading, spacing: 20) {
                    Text(currentQuote.text)
                        .font(.system(size: 20, design: .monospaced))
                        .foregroundColor(.white)
                        .multilineTextAlignment(.leading)
                        .lineSpacing(8)
                        .padding(20)
                        .frame(maxWidth: .infinity, alignment: .leading)

                    // Year progress
                    VStack(alignment: .leading, spacing: 5) {
                        Text(YearProgress.progressBar(for: currentDate, width: 30))
                            .font(.system(size: 14, design: .monospaced))
                            .foregroundColor(.white)

                        Text("Day \(Calendar.current.ordinality(of: .day, in: .year, for: currentDate) ?? 1) of 2026")
                            .font(.system(size: 12, design: .monospaced))
                            .foregroundColor(Color(hex: "666666"))
                    }
                    .padding(.horizontal, 20)
                }

                Spacer()

                // Instructions
                VStack(spacing: 10) {
                    Text("Add widget to home screen:")
                        .font(.system(size: 14, design: .monospaced))
                        .foregroundColor(Color(hex: "666666"))

                    Text("Long press → Edit Home Screen → +")
                        .font(.system(size: 12, design: .monospaced))
                        .foregroundColor(Color(hex: "444444"))
                }
                .padding(.bottom, 40)
            }
        }
        .onAppear {
            // Update quote every time the app opens
            currentDate = Date()
            currentQuote = QuoteProvider.shared.getQuote(for: currentDate)
        }
    }
}

#Preview {
    ContentView()
}
