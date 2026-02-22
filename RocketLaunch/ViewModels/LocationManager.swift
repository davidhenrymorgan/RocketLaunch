import CoreLocation
import SwiftUI

@Observable
@MainActor
final class LocationManager: NSObject, CLLocationManagerDelegate {
    private let manager = CLLocationManager()

    var userLocation: CLLocation?
    var userHeading: CLLocationDirection?
    var authorizationStatus: CLAuthorizationStatus = .notDetermined

    // Melbourne, FL fallback
    static let melbourneFL = CLLocation(latitude: 28.0836, longitude: -80.6081)

    var effectiveLocation: CLLocation {
        userLocation ?? Self.melbourneFL
    }

    override init() {
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyHundredMeters
        manager.headingFilter = 5
    }

    func requestPermission() {
        manager.requestWhenInUseAuthorization()
    }

    func startUpdating() {
        manager.startUpdatingLocation()
        if CLLocationManager.headingAvailable() {
            manager.startUpdatingHeading()
        }
    }

    func stopUpdating() {
        manager.stopUpdatingLocation()
        manager.stopUpdatingHeading()
    }

    // MARK: - Bearing calculation for a launch pad

    func bearingToPad(named padName: String) -> Double? {
        guard let padCoord = DirectionCalculator.coordinatesForPad(named: padName) else {
            return nil
        }
        return DirectionCalculator.bearing(from: effectiveLocation, to: padCoord)
    }

    func directionTextToPad(named padName: String) -> String? {
        guard let bearing = bearingToPad(named: padName) else { return nil }
        return DirectionCalculator.lookDirection(
            bearingToTarget: bearing,
            currentHeading: userHeading
        )
    }

    // MARK: - CLLocationManagerDelegate

    nonisolated func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        let location = locations.last
        Task { @MainActor in
            self.userLocation = location
        }
    }

    nonisolated func locationManager(_ manager: CLLocationManager, didUpdateHeading newHeading: CLHeading) {
        let heading = newHeading.trueHeading
        Task { @MainActor in
            self.userHeading = heading
        }
    }

    nonisolated func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        let status = manager.authorizationStatus
        Task { @MainActor in
            self.authorizationStatus = status
            if status == .authorizedWhenInUse || status == .authorizedAlways {
                self.startUpdating()
            }
        }
    }
}
