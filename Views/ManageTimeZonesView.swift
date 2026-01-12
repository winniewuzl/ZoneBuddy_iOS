import SwiftUI

struct ManageTimeZonesView: View {
    @Environment(\.dismiss) var dismiss
    @Binding var timeZones: [TimeZoneData]
    @State private var searchText = ""
    @State private var showingAddSheet = false
    @State private var editMode: EditMode = .active
    @FocusState private var isSearchFocused: Bool

    // All available time zones with unique IDs
    let availableTimeZones: [(id: String, city: String, identifier: String, emoji: String)] = [
        // North America
        ("ny", "New York", "America/New_York", "🗽"),
        ("la", "Los Angeles", "America/Los_Angeles", "🌴"),
        ("sf", "San Francisco", "America/Los_Angeles", "🌉"),
        ("chicago", "Chicago", "America/Chicago", "🌆"),
        ("denver", "Denver", "America/Denver", "⛰️"),
        ("phoenix", "Phoenix", "America/Phoenix", "🌵"),
        ("seattle", "Seattle", "America/Los_Angeles", "🌲"),
        ("miami", "Miami", "America/New_York", "🏖️"),
        ("boston", "Boston", "America/New_York", "🦞"),
        ("atlanta", "Atlanta", "America/New_York", "🍑"),
        ("toronto", "Toronto", "America/Toronto", "🍁"),
        ("vancouver", "Vancouver", "America/Vancouver", "🏔️"),
        ("mexico-city", "Mexico City", "America/Mexico_City", "🌮"),
        ("havana", "Havana", "America/Havana", "🇨🇺"),

        // South America
        ("sao-paulo", "São Paulo", "America/Sao_Paulo", "🇧🇷"),
        ("buenos-aires", "Buenos Aires", "America/Argentina/Buenos_Aires", "⚽"),
        ("rio", "Rio de Janeiro", "America/Sao_Paulo", "🏖️"),
        ("lima", "Lima", "America/Lima", "🇵🇪"),
        ("bogota", "Bogotá", "America/Bogota", "🇨🇴"),
        ("santiago", "Santiago", "America/Santiago", "🇨🇱"),

        // Europe
        ("london", "London", "Europe/London", "🏰"),
        ("paris", "Paris", "Europe/Paris", "🗼"),
        ("berlin", "Berlin", "Europe/Berlin", "🏛️"),
        ("madrid", "Madrid", "Europe/Madrid", "🇪🇸"),
        ("rome", "Rome", "Europe/Rome", "🏛️"),
        ("amsterdam", "Amsterdam", "Europe/Amsterdam", "🇳🇱"),
        ("zurich", "Zurich", "Europe/Zurich", "🇨🇭"),
        ("vienna", "Vienna", "Europe/Vienna", "🎻"),
        ("prague", "Prague", "Europe/Prague", "🇨🇿"),
        ("athens", "Athens", "Europe/Athens", "🇬🇷"),
        ("stockholm", "Stockholm", "Europe/Stockholm", "🇸🇪"),
        ("oslo", "Oslo", "Europe/Oslo", "🇳🇴"),
        ("copenhagen", "Copenhagen", "Europe/Copenhagen", "🇩🇰"),
        ("moscow", "Moscow", "Europe/Moscow", "🏛️"),
        ("istanbul", "Istanbul", "Europe/Istanbul", "🕌"),
        ("dublin", "Dublin", "Europe/Dublin", "🍀"),
        ("lisbon", "Lisbon", "Europe/Lisbon", "🇵🇹"),

        // Asia
        ("tokyo", "Tokyo", "Asia/Tokyo", "🗼"),
        ("seoul", "Seoul", "Asia/Seoul", "🇰🇷"),
        ("beijing", "Beijing", "Asia/Shanghai", "🇨🇳"),
        ("shanghai", "Shanghai", "Asia/Shanghai", "🏙️"),
        ("hong-kong", "Hong Kong", "Asia/Hong_Kong", "🏙️"),
        ("singapore", "Singapore", "Asia/Singapore", "🦁"),
        ("bangkok", "Bangkok", "Asia/Bangkok", "🛕"),
        ("manila", "Manila", "Asia/Manila", "🇵🇭"),
        ("jakarta", "Jakarta", "Asia/Jakarta", "🇮🇩"),
        ("kuala-lumpur", "Kuala Lumpur", "Asia/Kuala_Lumpur", "🇲🇾"),
        ("hanoi", "Hanoi", "Asia/Ho_Chi_Minh", "🇻🇳"),
        ("taipei", "Taipei", "Asia/Taipei", "🇹🇼"),
        ("dubai", "Dubai", "Asia/Dubai", "🏜️"),
        ("mumbai", "Mumbai", "Asia/Kolkata", "🕌"),
        ("delhi", "Delhi", "Asia/Kolkata", "🇮🇳"),
        ("bangalore", "Bangalore", "Asia/Kolkata", "🇮🇳"),
        ("karachi", "Karachi", "Asia/Karachi", "🇵🇰"),
        ("tehran", "Tehran", "Asia/Tehran", "🇮🇷"),
        ("tel-aviv", "Tel Aviv", "Asia/Jerusalem", "🇮🇱"),
        ("riyadh", "Riyadh", "Asia/Riyadh", "🇸🇦"),

        // Africa
        ("cairo", "Cairo", "Africa/Cairo", "🐪"),
        ("johannesburg", "Johannesburg", "Africa/Johannesburg", "🦁"),
        ("lagos", "Lagos", "Africa/Lagos", "🇳🇬"),
        ("nairobi", "Nairobi", "Africa/Nairobi", "🇰🇪"),
        ("casablanca", "Casablanca", "Africa/Casablanca", "🇲🇦"),

        // Oceania
        ("sydney", "Sydney", "Australia/Sydney", "🦘"),
        ("melbourne", "Melbourne", "Australia/Melbourne", "🏙️"),
        ("brisbane", "Brisbane", "Australia/Brisbane", "🇦🇺"),
        ("perth", "Perth", "Australia/Perth", "🇦🇺"),
        ("auckland", "Auckland", "Pacific/Auckland", "🥝"),
        ("wellington", "Wellington", "Pacific/Auckland", "🇳🇿"),
        ("fiji", "Fiji", "Pacific/Fiji", "🏝️")
    ]

    var filteredTimeZones: [(id: String, city: String, identifier: String, emoji: String)] {
        if searchText.isEmpty {
            return availableTimeZones
        }
        return availableTimeZones.filter { zone in
            zone.city.localizedCaseInsensitiveContains(searchText) ||
            zone.identifier.localizedCaseInsensitiveContains(searchText)
        }
    }

    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Search bar
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)
                    TextField("Search cities or timezone codes...", text: $searchText)
                        .textFieldStyle(PlainTextFieldStyle())
                        .autocorrectionDisabled()
                        .textInputAutocapitalization(.never)
                        .focused($isSearchFocused)
                        .submitLabel(.search)

                    if !searchText.isEmpty {
                        Button(action: {
                            searchText = ""
                            isSearchFocused = false
                        }) {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundColor(.gray)
                        }
                    }
                }
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(12)
                .padding()

                // Section header
                HStack {
                    Text("YOUR TIME ZONES")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(.gray)
                    Spacer()
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 8)

                // Time zones list
                List {
                    ForEach(timeZones) { zone in
                        TimeZoneRow(
                            timeZone: zone,
                            onDelete: {
                                withAnimation {
                                    if let index = timeZones.firstIndex(where: { $0.id == zone.id }) {
                                        timeZones.remove(at: index)
                                    }
                                }
                            },
                            onUpdateLabel: { newLabel in
                                if let index = timeZones.firstIndex(where: { $0.id == zone.id }) {
                                    timeZones[index] = TimeZoneData(
                                        cityName: zone.cityName,
                                        identifier: zone.timeZone.identifier,
                                        label: newLabel,
                                        emoji: zone.emoji
                                    )
                                }
                            }
                        )
                    }
                    .onMove { from, to in
                        withAnimation {
                            timeZones.move(fromOffsets: from, toOffset: to)
                        }
                    }
                    .onDelete { indexSet in
                        withAnimation {
                            timeZones.remove(atOffsets: indexSet)
                        }
                    }

                    // Add new timezone button
                    Button(action: { showingAddSheet = true }) {
                        HStack {
                            Image(systemName: "plus.circle.fill")
                                .foregroundColor(.blue)
                            Text("Add Time Zone")
                                .foregroundColor(.blue)
                        }
                    }
                    .moveDisabled(true)
                }
                .listStyle(InsetGroupedListStyle())
                .environment(\.editMode, $editMode)
            }
            .navigationTitle("Manage Time Zones")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: { dismiss() }) {
                        Image(systemName: "chevron.left")
                            .foregroundColor(.black)
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        isSearchFocused = false
                        dismiss()
                    }
                    .font(.system(size: 16, weight: .semibold))
                }
            }
            .toolbar {
                ToolbarItemGroup(placement: .keyboard) {
                    Spacer()
                    Button("Done") {
                        isSearchFocused = false
                    }
                    .font(.system(size: 16, weight: .semibold))
                }
            }
            .sheet(isPresented: $showingAddSheet) {
                AddTimeZoneSheet(
                    availableZones: filteredTimeZones,
                    onAdd: { city, identifier, emoji in
                        let newZone = TimeZoneData(
                            cityName: city,
                            identifier: identifier,
                            label: "",
                            emoji: emoji
                        )
                        timeZones.append(newZone)
                        showingAddSheet = false
                    }
                )
            }
        }
    }
}

struct TimeZoneRow: View {
    let timeZone: TimeZoneData
    let onDelete: () -> Void
    let onUpdateLabel: (String) -> Void
    @State private var editingLabel = false
    @State private var labelText = ""

    var body: some View {
        HStack {
            // Drag handle (automatically provided by List in edit mode)

            VStack(alignment: .leading, spacing: 4) {
                Text(timeZone.cityName)
                    .font(.system(size: 16, weight: .medium))
                Text(timeZone.timeZone.identifier)
                    .font(.system(size: 13))
                    .foregroundColor(.gray)
            }

            Spacer()

            if !timeZone.label.isEmpty {
                Text(timeZone.label)
                    .font(.system(size: 14))
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(Color.gray.opacity(0.2))
                    .cornerRadius(16)
                    .onTapGesture {
                        labelText = timeZone.label
                        editingLabel = true
                    }
            } else {
                Button("Add tag...") {
                    labelText = ""
                    editingLabel = true
                }
                .font(.system(size: 14))
                .foregroundColor(.gray)
            }

            Button(action: onDelete) {
                Image(systemName: "xmark.circle.fill")
                    .foregroundColor(.gray)
            }
            .buttonStyle(BorderlessButtonStyle())
        }
        .alert("Edit Label", isPresented: $editingLabel) {
            TextField("Label", text: $labelText)
            Button("Cancel", role: .cancel) { }
            Button("Save") {
                onUpdateLabel(labelText)
            }
        }
    }
}

struct AddTimeZoneSheet: View {
    @Environment(\.dismiss) var dismiss
    let availableZones: [(id: String, city: String, identifier: String, emoji: String)]
    let onAdd: (String, String, String) -> Void

    var body: some View {
        NavigationView {
            List(availableZones, id: \.id) { zone in
                Button(action: {
                    onAdd(zone.city, zone.identifier, zone.emoji)
                }) {
                    HStack {
                        Text(zone.emoji)
                            .font(.system(size: 24))
                        VStack(alignment: .leading) {
                            Text(zone.city)
                                .foregroundColor(.primary)
                            Text(zone.identifier)
                                .font(.system(size: 12))
                                .foregroundColor(.gray)
                        }
                    }
                }
            }
            .navigationTitle("Add Time Zone")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }
}
