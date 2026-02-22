import CoreLocation

enum DirectionCalculator {
    // Known launch pad coordinates (API does not provide lat/lon)
    private static let knownPads: [String: CLLocationCoordinate2D] = [
        // Kennedy Space Center
        "LC-39A": CLLocationCoordinate2D(latitude: 28.6083, longitude: -80.6041),
        "LC-39B": CLLocationCoordinate2D(latitude: 28.6272, longitude: -80.6208),
        // Cape Canaveral Space Force Station
        "SLC-40": CLLocationCoordinate2D(latitude: 28.5621, longitude: -80.5772),
        "SLC-41": CLLocationCoordinate2D(latitude: 28.5833, longitude: -80.5833),
        "SLC-37": CLLocationCoordinate2D(latitude: 28.5317, longitude: -80.5658),
        // Vandenberg
        "SLC-4E": CLLocationCoordinate2D(latitude: 34.6321, longitude: -120.6108),
        // Wallops
        "Pad 0A": CLLocationCoordinate2D(latitude: 37.8337, longitude: -75.4881),
        "Pad 0B": CLLocationCoordinate2D(latitude: 37.8427, longitude: -75.4879),
    ]

    /// Look up coordinates for a pad by name (substring match)
    static func coordinatesForPad(named padName: String) -> CLLocationCoordinate2D? {
        // Exact match first
        if let coord = knownPads[padName] { return coord }
        // Substring match
        for (key, coord) in knownPads {
            if padName.contains(key) { return coord }
        }
        return nil
    }

    /// Calculate bearing (0-360 degrees from north) between two locations
    static func bearing(from: CLLocation, to: CLLocationCoordinate2D) -> Double {
        let fromLat = from.coordinate.latitude * .pi / 180
        let fromLon = from.coordinate.longitude * .pi / 180
        let toLat = to.latitude * .pi / 180
        let toLon = to.longitude * .pi / 180

        let dLon = toLon - fromLon
        let y = sin(dLon) * cos(toLat)
        let x = cos(fromLat) * sin(toLat) - sin(fromLat) * cos(toLat) * cos(dLon)

        var bearing = atan2(y, x) * 180 / .pi
        bearing = (bearing + 360).truncatingRemainder(dividingBy: 360)
        return bearing
    }

    /// Convert degrees to cardinal direction text
    static func cardinalDirection(degrees: Double) -> String {
        let directions = [
            "North", "North-Northeast", "Northeast", "East-Northeast",
            "East", "East-Southeast", "Southeast", "South-Southeast",
            "South", "South-Southwest", "Southwest", "West-Southwest",
            "West", "West-Northwest", "Northwest", "North-Northwest"
        ]
        let index = Int((degrees + 11.25) / 22.5) % 16
        return directions[index]
    }

    /// User-facing direction text considering device heading
    static func lookDirection(bearingToTarget: Double, currentHeading: Double?) -> String {
        guard let heading = currentHeading else {
            return "Look \(cardinalDirection(degrees: bearingToTarget))"
        }

        var relative = bearingToTarget - heading
        if relative < 0 { relative += 360 }

        switch relative {
        case 0..<22.5, 337.5..<360: return "Straight ahead"
        case 22.5..<67.5: return "Look slightly right"
        case 67.5..<112.5: return "Look right"
        case 112.5..<157.5: return "Look behind-right"
        case 157.5..<202.5: return "Look behind you"
        case 202.5..<247.5: return "Look behind-left"
        case 247.5..<292.5: return "Look left"
        case 292.5..<337.5: return "Look slightly left"
        default: return "Look \(cardinalDirection(degrees: bearingToTarget))"
        }
    }
}
