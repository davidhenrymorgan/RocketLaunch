import Foundation

// MARK: - API Response Wrapper

struct LaunchResponse: Codable, Sendable {
    let validAuth: Bool
    let count: Int
    let limit: Int
    let total: Int
    let lastPage: Int
    let result: [Launch]

    enum CodingKeys: String, CodingKey {
        case validAuth = "valid_auth"
        case count, limit, total
        case lastPage = "last_page"
        case result
    }
}

// MARK: - Launch

struct Launch: Codable, Identifiable, Hashable, Sendable {
    let id: Int
    let cosparId: String?
    let sortDate: String
    let name: String
    let provider: Provider?
    let vehicle: Vehicle?
    let pad: Pad?
    let missions: [Mission]?
    let missionDescription: String?
    let launchDescription: String?
    let winOpen: String?
    let t0: String?
    let winClose: String?
    let estDate: EstimatedDate?
    let dateStr: String?
    let tags: [Tag]?
    let slug: String?
    let weatherSummary: String?
    let weatherTemp: String?
    let weatherCondition: String?
    let weatherWindMph: String?
    let weatherIcon: String?
    let quicktext: String?
    let suborbital: Bool?
    let modified: String?

    enum CodingKeys: String, CodingKey {
        case id
        case cosparId = "cospar_id"
        case sortDate = "sort_date"
        case name, provider, vehicle, pad, missions
        case missionDescription = "mission_description"
        case launchDescription = "launch_description"
        case winOpen = "win_open"
        case t0
        case winClose = "win_close"
        case estDate = "est_date"
        case dateStr = "date_str"
        case tags, slug
        case weatherSummary = "weather_summary"
        case weatherTemp = "weather_temp"
        case weatherCondition = "weather_condition"
        case weatherWindMph = "weather_wind_mph"
        case weatherIcon = "weather_icon"
        case quicktext, suborbital, modified
    }

    // MARK: - Computed Properties

    var launchDate: Date? {
        let isoFormatter = ISO8601DateFormatter()
        isoFormatter.formatOptions = [.withInternetDateTime]

        // Try t0 first (most precise)
        if let t0, let date = isoFormatter.date(from: t0) {
            return date
        }
        // Fallback to window open
        if let winOpen, let date = isoFormatter.date(from: winOpen) {
            return date
        }
        // Last resort: sort_date is a Unix timestamp string
        if let timestamp = TimeInterval(sortDate) {
            return Date(timeIntervalSince1970: timestamp)
        }
        return nil
    }

    var vehicleName: String { vehicle?.name ?? "Unknown Vehicle" }
    var providerName: String { provider?.name ?? "Unknown Provider" }
    var padName: String { pad?.name ?? "Unknown Pad" }
    var locationName: String { pad?.location?.name ?? "Unknown Location" }

    func hash(into hasher: inout Hasher) { hasher.combine(id) }
    static func == (lhs: Launch, rhs: Launch) -> Bool { lhs.id == rhs.id }
}

// MARK: - Nested Types

struct Provider: Codable, Hashable, Sendable {
    let id: Int
    let name: String
    let slug: String?
}

struct Vehicle: Codable, Hashable, Sendable {
    let id: Int
    let name: String
    let companyId: Int?
    let slug: String?

    enum CodingKeys: String, CodingKey {
        case id, name
        case companyId = "company_id"
        case slug
    }
}

struct Pad: Codable, Hashable, Sendable {
    let id: Int
    let name: String
    let location: PadLocation?
}

struct PadLocation: Codable, Hashable, Sendable {
    let id: Int
    let name: String
    let state: String?
    let statename: String?
    let country: String?
    let slug: String?
}

struct Mission: Codable, Hashable, Sendable {
    let id: Int
    let name: String?
    let description: String?
}

struct EstimatedDate: Codable, Hashable, Sendable {
    let month: Int?
    let day: Int?
    let year: Int?
    let quarter: Int?
}

struct Tag: Codable, Hashable, Sendable {
    let id: Int
    let text: String
}
