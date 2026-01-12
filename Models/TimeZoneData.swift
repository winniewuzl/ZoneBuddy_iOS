import Foundation
import SwiftUI

struct TimeZoneData: Identifiable {
    let id = UUID()
    let cityName: String
    let timeZone: TimeZone
    let label: String
    let emoji: String

    init(cityName: String, identifier: String, label: String = "", emoji: String = "🌍") {
        self.cityName = cityName
        self.timeZone = TimeZone(identifier: identifier) ?? TimeZone.current
        self.label = label
        self.emoji = emoji
    }

    func time(for date: Date) -> Date {
        return date
    }

    func abbreviation(for date: Date) -> String {
        return timeZone.abbreviation(for: date) ?? ""
    }

    // Calculate brightness based on time of day (0.0 = midnight, 1.0 = noon)
    func brightness(for date: Date) -> Double {
        let calendar = Calendar.current
        let components = calendar.dateComponents(in: timeZone, from: date)
        let hour = Double(components.hour ?? 12)
        let minute = Double(components.minute ?? 0)
        let hourDecimal = hour + minute / 60.0

        // Peak brightness at noon (12), darkest at midnight (0/24)
        // Using a sine wave for smooth transition
        let normalizedHour = hourDecimal / 24.0
        let brightness = (cos((normalizedHour - 0.5) * 2 * .pi) + 1) / 2

        return brightness
    }

    // Get background color based on time of day
    func backgroundColor(for date: Date) -> [Color] {
        let brightness = brightness(for: date)

        if brightness > 0.7 {
            // Daytime - light colors
            return [Color(red: 0.95, green: 0.95, blue: 0.98), Color(red: 0.90, green: 0.92, blue: 0.98)]
        } else if brightness > 0.4 {
            // Twilight - orange/pink
            return [Color(red: 1.0, green: 0.85, blue: 0.7), Color(red: 1.0, green: 0.75, blue: 0.8)]
        } else if brightness > 0.3 {
            // Dusk - deeper colors
            return [Color(red: 0.4, green: 0.5, blue: 0.7), Color(red: 0.6, green: 0.4, blue: 0.6)]
        } else {
            // Night - dark colors
            return [Color(red: 0.15, green: 0.18, blue: 0.25), Color(red: 0.2, green: 0.25, blue: 0.35)]
        }
    }

    func textColor(for date: Date) -> Color {
        let brightness = brightness(for: date)
        return brightness > 0.5 ? .black : .white
    }
}
