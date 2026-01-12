import SwiftUI

struct ContentView: View {
    @State private var selectedTime = Date()
    @State private var dragOffset: CGFloat = 0
    @State private var isDragging = false
    @State private var showingDatePicker = false
    @State private var showingManageTimeZones = false

    let cardHeight: CGFloat = 80

    @State private var timeZones: [TimeZoneData] = [
        TimeZoneData(cityName: "Your Location", identifier: TimeZone.current.identifier, emoji: "📍"),
        TimeZoneData(cityName: "San Francisco", identifier: "America/Los_Angeles", label: "HOME", emoji: "🌉"),
        TimeZoneData(cityName: "New York", identifier: "America/New_York", label: "WORK", emoji: "🗽"),
        TimeZoneData(cityName: "London", identifier: "Europe/London", label: "TEAM", emoji: "🏰"),
        TimeZoneData(cityName: "Tokyo", identifier: "Asia/Tokyo", label: "FRIENDS", emoji: "🗼"),
        TimeZoneData(cityName: "Sydney", identifier: "Australia/Sydney", label: "FAMILY", emoji: "🦘")
    ]

    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // Gradient background
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(red: 1.0, green: 0.85, blue: 0.85),
                        Color(red: 1.0, green: 0.9, blue: 0.8),
                        Color(red: 0.95, green: 0.85, blue: 1.0)
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                VStack(spacing: 0) {
                    // Header
                    HStack {
                        Text("ZoneBuddy")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundColor(.black.opacity(0.8))

                        Spacer()

                        // Current date display with tap gesture
                        Button(action: {
                            showingDatePicker = true
                        }) {
                            HStack(spacing: 8) {
                                Image(systemName: "calendar")
                                    .font(.system(size: 14))
                                Text(formattedDate)
                                    .font(.system(size: 14, weight: .medium))
                            }
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(Color.white.opacity(0.7))
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                            .foregroundColor(.black.opacity(0.7))
                        }

                        Button(action: {
                            showingManageTimeZones = true
                        }) {
                            Image(systemName: "gearshape")
                                .font(.system(size: 16))
                                .foregroundColor(.black.opacity(0.7))
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.vertical, 16)

                    // Time zone cards
                    ScrollView {
                        VStack(spacing: 12) {
                            ForEach(timeZones) { timeZone in
                                TimeZoneCard(
                                    timeZoneData: timeZone,
                                    currentTime: selectedTime,
                                    dragOffset: dragOffset,
                                    cardHeight: cardHeight,
                                    onDrag: { offset in
                                        handleDrag(offset: offset, geometry: geometry)
                                    }
                                )
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.bottom, 20)
                    }
                }
            }
        }
        .onAppear {
            // Initialize drag offset to center
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                dragOffset = UIScreen.main.bounds.width / 2
            }
        }
        .sheet(isPresented: $showingDatePicker) {
            VStack(spacing: 20) {
                Text("Select Date")
                    .font(.system(size: 20, weight: .semibold))
                    .padding(.top, 20)

                DatePicker(
                    "Date",
                    selection: Binding(
                        get: { selectedTime },
                        set: { newValue in
                            selectedTime = newValue
                            // Auto-dismiss after selection
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                                showingDatePicker = false
                            }
                        }
                    ),
                    displayedComponents: [.date]
                )
                .datePickerStyle(.graphical)
                .padding()
            }
            .presentationDetents([.medium])
        }
        .sheet(isPresented: $showingManageTimeZones) {
            ManageTimeZonesView(timeZones: $timeZones)
        }
    }

    private var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM d"
        return formatter.string(from: selectedTime)
    }

    private func handleDrag(offset: CGFloat, geometry: GeometryProxy) {
        isDragging = true
        dragOffset = offset

        // Map the drag offset to time of day
        // Assuming each card represents 24 hours, map the width to 24 hours
        let totalWidth = geometry.size.width - 32 // Account for padding
        let normalizedOffset = min(max(offset - 16, 0), totalWidth)
        let hourFraction = (normalizedOffset / totalWidth) * 24.0

        let calendar = Calendar.current
        var components = calendar.dateComponents([.year, .month, .day], from: selectedTime)
        let hours = Int(hourFraction)
        let minutes = Int((hourFraction - Double(hours)) * 60)

        components.hour = hours
        components.minute = minutes
        components.second = 0

        if let newTime = calendar.date(from: components) {
            selectedTime = newTime
        }
    }
}

#Preview {
    ContentView()
}
