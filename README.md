# TimeZone Picker - iOS App

An interactive iOS app inspired by [tryelsewhen.com](https://www.tryelsewhen.com) that makes it super easy to visualize times across multiple time zones.

## Features

- **Interactive Time Selection**: Drag your finger anywhere on any time zone card to select a time
- **Synchronized Display**: All time zones update simultaneously as you drag
- **Dynamic Shading**: Background colors change based on time of day (light during day, dark at night, orange/pink during twilight)
- **Beautiful Gradient Backgrounds**: Each card shows a gradient that reflects the time of day in that zone
- **Multiple Time Zones**: Display multiple cities with custom labels (Home, Work, Team, Friends, Family)

## Project Structure

```
TimeZonePicker/
├── TimeZonePickerApp.swift       # App entry point
├── ContentView.swift              # Main view with all time zones
├── Models/
│   └── TimeZoneData.swift        # Time zone data model
├── Views/
│   └── TimeZoneCard.swift        # Individual time zone card component
└── Assets.xcassets/               # App assets
```

## Setup Instructions

### Option 1: Create New Xcode Project (Recommended)

1. Open Xcode
2. Select "Create a new Xcode project"
3. Choose "iOS" → "App"
4. Name it "TimeZonePicker"
5. Set Interface to "SwiftUI"
6. Set Language to "Swift"
7. Choose your save location
8. Once created, **replace** the generated files with the ones in this directory:
   - Replace `ContentView.swift`
   - Replace `TimeZonePickerApp.swift` (or your `[ProjectName]App.swift`)
   - Copy the `Models/` folder into your project
   - Copy the `Views/` folder into your project

### Option 2: Manual Setup

If you want to manually create the Xcode project:

```bash
# In Xcode:
# 1. File → New → Project
# 2. iOS → App
# 3. Product Name: TimeZonePicker
# 4. Interface: SwiftUI
# 5. Language: Swift
# 6. Create the project

# Then add the Swift files to your project through Xcode:
# - Right-click on your project folder
# - Add Files to "TimeZonePicker"
# - Select all .swift files from this directory
```

## How It Works

### Time Selection
- Drag anywhere on any time zone card
- The drag position maps to a time of day (left = midnight, right = 11:59 PM)
- All cards update simultaneously showing the equivalent time in each zone

### Day/Night Shading
The app calculates the local time for each zone and applies color gradients:
- **Daytime** (brightness > 0.7): Light blue/white colors
- **Twilight** (brightness 0.4-0.7): Orange/pink gradients
- **Dusk** (brightness 0.3-0.4): Purple/deep blue colors
- **Night** (brightness < 0.3): Dark blue/navy colors

### Vertical Indicator Line
A white vertical line shows across all cards, synchronized to your selected time position.

## Customization

### Adding Time Zones
Edit the `timeZones` array in [ContentView.swift](ContentView.swift):

```swift
let timeZones: [TimeZoneData] = [
    TimeZoneData(cityName: "Your City", identifier: "Region/City", label: "LABEL", emoji: "🌍"),
    // Add more...
]
```

Common time zone identifiers:
- `America/New_York` - Eastern Time
- `America/Chicago` - Central Time
- `America/Denver` - Mountain Time
- `America/Los_Angeles` - Pacific Time
- `Europe/London` - UK
- `Europe/Paris` - Central European
- `Asia/Tokyo` - Japan
- `Asia/Shanghai` - China
- `Australia/Sydney` - Australian Eastern

### Changing Colors
Modify the gradient colors in [TimeZoneData.swift](Models/TimeZoneData.swift) in the `backgroundColor(for:)` method.

## Running the App

1. Open the project in Xcode
2. Select your target device (iPhone simulator or physical device)
3. Press `Cmd + R` to build and run
4. Start dragging on any time zone card to see the magic!

## Future Enhancements

- Widget extension for home screen
- Save custom time zone configurations
- Add more time zones dynamically
- Share time zone comparisons
- Calendar integration
- Meeting scheduler mode

## Requirements

- iOS 15.0+
- Xcode 13.0+
- Swift 5.5+
