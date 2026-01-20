# Intentional Living Widget

A minimal iOS home screen widget displaying daily motivational quotes and mindset reminders for intentional living.

## Features

- **Daily Quotes**: 365 unique quotes rotating daily at 5:00am
- **Year Progress**: Visual progress bar showing current year completion
- **Two Widget Sizes**:
  - Small (2×2): Quote only
  - Medium (4×2): Quote + year progress bar
- **Minimal Design**: Dark background, monospace font, generous padding

## Setup Instructions

### 1. Create Xcode Project

1. Open Xcode
2. Create new project: **File > New > Project**
3. Select **iOS > App**
4. Configure:
   - Product Name: `IntentionalWidget`
   - Interface: SwiftUI
   - Language: Swift
   - Minimum iOS Version: 17.0

### 2. Add Widget Extension

1. **File > New > Target**
2. Select **Widget Extension**
3. Configure:
   - Product Name: `IntentionalWidgetExtension`
   - Include Configuration Intent: No
4. Click **Activate** when prompted

### 3. Add Source Files

Copy all Swift files from the repository to your Xcode project:

**Main App Files:**
- `IntentionalWidget/IntentionalWidgetApp.swift`
- `IntentionalWidget/ContentView.swift`
- `IntentionalWidget/Resources/quotes.json` (Add to both app and widget targets)

**Widget Files (Add to Widget Extension target):**
- `IntentionalWidget/Widget/IntentionalWidget.swift`
- `IntentionalWidget/Widget/IntentionalWidgetEntryView.swift`
- `IntentionalWidget/Widget/SmallWidgetView.swift`
- `IntentionalWidget/Widget/MediumWidgetView.swift`
- `IntentionalWidget/Widget/QuoteProvider.swift`
- `IntentionalWidget/Widget/YearProgress.swift`

**Important:** Ensure `quotes.json` is added to both the main app target and widget extension target:
- Select file in Xcode
- Check both targets in File Inspector (right panel)

### 4. Configure Bundle Identifiers

1. Select project in navigator
2. Select main app target
3. Set Bundle Identifier: `com.yourname.IntentionalWidget`
4. Select widget extension target
5. Set Bundle Identifier: `com.yourname.IntentionalWidget.IntentionalWidgetExtension`

### 5. Configure Signing

1. Select each target (app + extension)
2. Go to **Signing & Capabilities**
3. Check **Automatically manage signing**
4. Select your Apple Developer account

### 6. Build and Run

1. Select your iPhone as target device
2. Build and run (⌘R)
3. App should launch on your device

### 7. Add Widget to Home Screen

1. Long press on home screen
2. Tap **+** button (top left)
3. Search for "Intentional Living"
4. Select widget size (Small or Medium)
5. Tap **Add Widget**
6. Position and tap **Done**

## Architecture

### Quote Rotation
- One quote per day, deterministic by date
- Changes at 5:00am local time
- Algorithm: `dayOfYear % 365`

### Year Progress
- Calculated: `dayOfYear / daysInYear`
- Updates daily with quote rotation

### Design System
- Background: `#0a0a0a` (near black)
- Text: `#ffffff` (white)
- Font: SF Mono (system monospace)
- Progress bar: `█` (filled), `░` (empty)

## File Structure

```
IntentionalWidget/
├── IntentionalWidget/
│   ├── IntentionalWidgetApp.swift
│   ├── ContentView.swift
│   ├── Info.plist
│   ├── Resources/
│   │   └── quotes.json
│   └── Widget/
│       ├── IntentionalWidget.swift
│       ├── IntentionalWidgetEntryView.swift
│       ├── SmallWidgetView.swift
│       ├── MediumWidgetView.swift
│       ├── QuoteProvider.swift
│       └── YearProgress.swift
└── IntentionalWidgetExtension/
    └── Info.plist
```

## Quote Categories

365 quotes across three categories:

1. **North Star** (~120 quotes): Identity, vision, what matters
2. **Action Nudges** (~120 quotes): Bias toward doing, movement over perfection
3. **Anti-Procrastination** (~125 quotes): Direct callouts on avoidance

## Requirements

- iOS 17.0+
- Xcode 15.0+
- iPhone (physical device recommended for testing)

## Troubleshooting

### Widget not updating
- Widgets update at 5:00am local time
- Force quit app and reopen
- Remove and re-add widget

### Quotes not loading
- Verify `quotes.json` is in both app and widget targets
- Check File Inspector > Target Membership
- Clean build folder (⇧⌘K) and rebuild

### Build errors
- Ensure all files are in correct targets
- Verify bundle identifiers are unique
- Check signing configuration

## License

MIT License - See LICENSE file for details
