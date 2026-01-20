# Quick Setup Guide

## Manual Xcode Setup (Recommended)

### Step 1: Create New Project
```
1. Open Xcode
2. File > New > Project
3. iOS > App
4. Name: IntentionalWidget
5. Interface: SwiftUI
6. Language: Swift
7. Minimum iOS: 17.0
```

### Step 2: Add Widget Extension
```
1. File > New > Target
2. Widget Extension
3. Name: IntentionalWidgetExtension
4. Include Configuration Intent: NO
5. Click Activate
```

### Step 3: Copy Files

**Delete these default files:**
- Delete `ContentView.swift` (we'll replace it)
- Delete `IntentionalWidgetExtension.swift` (we'll replace it)

**Add Main App files to main target:**
```
IntentionalWidget/
├── IntentionalWidgetApp.swift
├── ContentView.swift
└── Resources/
    └── quotes.json (⚠️ CHECK BOTH TARGETS)
```

**Add Widget files to Widget Extension target:**
```
IntentionalWidget/Widget/
├── IntentionalWidget.swift
├── IntentionalWidgetEntryView.swift
├── SmallWidgetView.swift
├── MediumWidgetView.swift
├── QuoteProvider.swift
└── YearProgress.swift
```

### Step 4: Configure quotes.json

**CRITICAL:** quotes.json must be in BOTH targets
```
1. Select quotes.json in Xcode
2. Open File Inspector (right panel)
3. Under "Target Membership" check BOTH:
   ☑️ IntentionalWidget
   ☑️ IntentionalWidgetExtension
```

### Step 5: Bundle Identifiers
```
Main App:
- Bundle ID: com.yourname.IntentionalWidget

Widget Extension:
- Bundle ID: com.yourname.IntentionalWidget.IntentionalWidgetExtension
```

### Step 6: Signing
```
1. Select IntentionalWidget target
2. Signing & Capabilities
3. ☑️ Automatically manage signing
4. Select your Team

5. Repeat for IntentionalWidgetExtension target
```

### Step 7: Build & Run
```
1. Select your iPhone as target
2. ⌘R (Run)
3. App should launch
```

### Step 8: Add Widget to Home Screen
```
1. Long press home screen
2. Tap + (top left)
3. Search "Intentional Living"
4. Select widget size
5. Add Widget
```

## Common Issues

### "quotes.json not found"
**Solution:** Verify quotes.json is in BOTH targets
- Select file
- File Inspector > Target Membership
- Check both boxes

### Widget shows placeholder
**Solution:**
- Force quit app
- Reopen app
- Wait 30 seconds
- Widget should update

### Build fails
**Solution:**
- Clean Build Folder (⇧⌘K)
- Quit Xcode
- Delete DerivedData: `~/Library/Developer/Xcode/DerivedData`
- Reopen project
- Build again

## File Structure Checklist

```
IntentionalWidget.xcodeproj/
└── project.pbxproj

IntentionalWidget/
├── IntentionalWidgetApp.swift          [Target: App]
├── ContentView.swift                    [Target: App]
├── Info.plist                           [Target: App]
├── Resources/
│   └── quotes.json                      [Target: App + Extension]
└── Widget/
    ├── IntentionalWidget.swift          [Target: Extension]
    ├── IntentionalWidgetEntryView.swift [Target: Extension]
    ├── SmallWidgetView.swift            [Target: Extension]
    ├── MediumWidgetView.swift           [Target: Extension]
    ├── QuoteProvider.swift              [Target: Extension]
    └── YearProgress.swift               [Target: Extension]

IntentionalWidgetExtension/
└── Info.plist                           [Target: Extension]
```

## Testing Checklist

- [ ] App launches without crash
- [ ] Today's quote appears in app
- [ ] Year progress bar shows correct percentage
- [ ] Small widget displays quote centered
- [ ] Medium widget displays quote + progress bar
- [ ] Widget updates at 5:00am (wait or test by changing device time)
- [ ] Quote changes when day changes
- [ ] Progress bar fills correctly

## Next Steps

1. Test on physical device
2. Try both widget sizes
3. Verify quote rotation (change device date to test)
4. Check 5:00am update (optional)

## Support

If you encounter issues not covered here:
1. Check README.md for detailed documentation
2. Verify all files are in correct targets
3. Clean build and restart Xcode
4. Ensure iOS 17.0+ device/simulator
