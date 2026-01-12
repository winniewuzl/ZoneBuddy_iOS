import SwiftUI

struct TimeZoneCard: View {
    let timeZoneData: TimeZoneData
    let currentTime: Date
    let dragOffset: CGFloat
    let cardHeight: CGFloat
    let onDrag: (CGFloat) -> Void

    private var formattedTime: String {
        let formatter = DateFormatter()
        formatter.timeZone = timeZoneData.timeZone
        formatter.dateFormat = "h:mm"
        return formatter.string(from: currentTime)
    }

    private var period: String {
        let formatter = DateFormatter()
        formatter.timeZone = timeZoneData.timeZone
        formatter.dateFormat = "a"
        return formatter.string(from: currentTime)
    }

    var body: some View {
        ZStack(alignment: .leading) {
            // Background gradient based on time of day
            LinearGradient(
                gradient: Gradient(colors: timeZoneData.backgroundColor(for: currentTime)),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .clipShape(RoundedRectangle(cornerRadius: 16))

            HStack(spacing: 12) {
                // Emoji and city info
                HStack(spacing: 8) {
                    Text(timeZoneData.emoji)
                        .font(.system(size: 24))

                    VStack(alignment: .leading, spacing: 2) {
                        Text(timeZoneData.cityName)
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(timeZoneData.textColor(for: currentTime))

                        HStack(spacing: 4) {
                            if !timeZoneData.label.isEmpty {
                                Text(timeZoneData.label)
                                    .font(.system(size: 12))
                                    .foregroundColor(timeZoneData.textColor(for: currentTime).opacity(0.7))
                                Text("·")
                                    .foregroundColor(timeZoneData.textColor(for: currentTime).opacity(0.5))
                            }
                            Text(timeZoneData.abbreviation(for: currentTime))
                                .font(.system(size: 12))
                                .foregroundColor(timeZoneData.textColor(for: currentTime).opacity(0.7))
                        }
                    }
                }

                Spacer()

                // Time display
                HStack(alignment: .firstTextBaseline, spacing: 4) {
                    Text(formattedTime)
                        .font(.system(size: 32, weight: .medium))
                        .foregroundColor(timeZoneData.textColor(for: currentTime))

                    Text(period)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(timeZoneData.textColor(for: currentTime).opacity(0.8))
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)

            // Vertical indicator line
            Rectangle()
                .fill(Color.white.opacity(0.6))
                .frame(width: 2)
                .offset(x: dragOffset - 1)
        }
        .frame(height: cardHeight)
        .contentShape(Rectangle())
        .gesture(
            DragGesture(minimumDistance: 0)
                .onChanged { value in
                    onDrag(value.location.x)
                }
        )
    }
}
