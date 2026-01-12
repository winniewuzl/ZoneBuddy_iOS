# ZoneBuddy Changelog

## Version 1.1 - Latest Updates

### ✅ Implemented Features

1. **Date Picker**
   - Click the calendar icon to open a date picker
   - Select any date to see times for that day
   - Time of day is preserved when changing dates

2. **Timezone Management**
   - Click the gear icon to open "Manage Time Zones"
   - Add new time zones from a list of 28+ cities worldwide
   - Remove time zones by clicking the X button
   - Reorder time zones by dragging (uses iOS drag handles)
   - Add custom labels to time zones (Home, Work, Team, etc.)
   - Search for cities or timezone codes

3. **Rebranding**
   - App renamed from "Elsewhen" to "ZoneBuddy"

4. **UI Cleanup**
   - Removed the undo/refresh icon (arrow.clockwise)
   - Removed the menu icon (line.3.horizontal)
   - Cleaner header with just: Title, Date, and Settings

### 📁 New Files

- [Views/ManageTimeZonesView.swift](Views/ManageTimeZonesView.swift) - Complete timezone management interface
  - Search functionality
  - Add/remove timezones
  - Reorder with drag and drop
  - Custom label editing

### 🔧 Modified Files

- [ContentView.swift](ContentView.swift)
  - Added date picker sheet
  - Added timezone management sheet
  - Changed title to "ZoneBuddy"
  - Removed unnecessary toolbar buttons
  - Made timeZones array mutable (@State)
  - Date selection now preserves time of day

### 🎨 Features Overview

#### Date Selection
```swift
// Tap the calendar button to open date picker
Button(action: { showingDatePicker = true }) { ... }

// Date picker preserves the selected time
DatePicker("Date", selection: $selectedTime, displayedComponents: [.date])
```

#### Timezone Management
```swift
// Full management interface with:
- Search bar for filtering cities
- Drag handles for reordering
- X buttons for deletion
- Label editing (tap existing label or "Add tag...")
- Add button to browse available timezones
```

### 🌍 Available Time Zones

The app now supports 28+ time zones including:
- North America: New York, Los Angeles, San Francisco, Chicago, Denver, Toronto, Vancouver, Mexico City
- Europe: London, Paris, Berlin, Moscow, Istanbul
- Asia: Tokyo, Hong Kong, Singapore, Shanghai, Seoul, Bangkok, Dubai, Mumbai
- Oceania: Sydney, Melbourne, Auckland
- South America: São Paulo, Buenos Aires
- Africa: Cairo, Johannesburg

### 🚀 How to Use

1. **Change Date**: Tap calendar icon → select date → tap Done
2. **Manage Zones**: Tap gear icon → add/remove/reorder zones → tap Done
3. **Add Labels**: In manage view, tap "Add tag..." → enter label → Save
4. **Reorder**: In manage view, drag zones using the ≡ handle
5. **Interactive Time**: Drag horizontally on any card to change time

### 📱 Technical Details

- All timezone data is stored in `@State` for dynamic updates
- Changes in management view immediately reflect in main view
- Date picker is a bottom sheet (`.presentationDetents([.medium])`)
- Management view is a full-screen sheet with navigation

### 🎯 Next Steps (Optional Enhancements)

- Persist timezone preferences using UserDefaults
- Add widget support for home screen
- iCloud sync for multiple devices
- Share timezone snapshot as image
- Meeting scheduler mode
- Dark mode support
