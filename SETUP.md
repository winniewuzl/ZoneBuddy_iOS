# Quick Setup Guide

## Fastest Way to Get Started

1. **Open Xcode**
   ```bash
   open -a Xcode
   ```

2. **Create New Project**
   - File → New → Project (or `Cmd + Shift + N`)
   - Choose: **iOS** → **App**
   - Click **Next**

3. **Configure Project**
   - Product Name: `TimeZonePicker`
   - Team: (Select your team or leave as None for simulator)
   - Organization Identifier: `com.yourname` (or anything you like)
   - Interface: **SwiftUI**
   - Language: **Swift**
   - Click **Next** and choose where to save (Desktop is fine)

4. **Replace Files**
   - In Xcode's Project Navigator (left sidebar), you'll see:
     - `TimeZonePickerApp.swift`
     - `ContentView.swift`
   - **Delete** these two files (right-click → Delete → Move to Trash)

5. **Add Our Files**
   - Right-click on the blue `TimeZonePicker` folder (top of project navigator)
   - Select "Add Files to TimeZonePicker..."
   - Navigate to `/Users/thomasriedl/Desktop/TimeZonePicker/`
   - Select ALL `.swift` files and the folders:
     - `TimeZonePickerApp.swift`
     - `ContentView.swift`
     - `Models` folder
     - `Views` folder
   - Make sure "Copy items if needed" is **UNCHECKED** (they're already in the right place)
   - Make sure "Create groups" is selected
   - Click **Add**

6. **Run the App**
   - Choose any iPhone simulator from the device dropdown (top-left, next to the play button)
   - Press the **Play** button (or `Cmd + R`)
   - Wait for the build to complete
   - The app will launch in the simulator!

## What You Should See

- A gradient background (pink/orange/purple)
- Multiple time zone cards stacked vertically
- Each card showing a different city and time
- **Try dragging your finger** across any card - all times should update!
- The background of each card changes color based on whether it's day or night in that zone

## Troubleshooting

### "No such module" errors
- Make sure all files are added to the project target
- Clean build: `Cmd + Shift + K`, then build again `Cmd + B`

### Files not appearing in Xcode
- Make sure you selected "Create groups" not "Create folder references"
- Try dragging the files directly into Xcode's Project Navigator

### Simulator not launching
- Try selecting a different simulator (iPhone 15 Pro works great)
- Xcode → Preferences → Locations → Command Line Tools should be set

## Next Steps

Once it's running, try:
1. **Drag horizontally** on any card to change the time
2. Watch how the **indicator line** moves across all cards
3. Notice how **colors change** as you drag through day/night times
4. Try dragging to **midnight** (far left) or **noon** (center) to see the color transitions

Enjoy your time zone picker! 🌍✨
