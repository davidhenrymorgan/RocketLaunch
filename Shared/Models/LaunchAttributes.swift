import ActivityKit
import Foundation

struct LaunchAttributes: ActivityAttributes {
    // Static data set when activity starts
    let missionName: String
    let vehicleName: String
    let providerName: String
    let padName: String
    let locationName: String
    let launchId: Int

    // Dynamic data that can be updated during the activity
    struct ContentState: Codable, Hashable {
        let launchDate: Date
        let status: LaunchStatus
        let statusMessage: String
    }
}

enum LaunchStatus: String, Codable, Hashable, Sendable {
    case upcoming
    case go
    case hold
    case tbd
    case launched
    case scrubbed

    var displayText: String {
        switch self {
        case .upcoming: "T-minus"
        case .go: "GO"
        case .hold: "HOLD"
        case .tbd: "Time TBD"
        case .launched: "LAUNCHED"
        case .scrubbed: "SCRUBBED"
        }
    }
}
