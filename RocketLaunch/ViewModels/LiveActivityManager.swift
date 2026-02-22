import ActivityKit
import Foundation
import SwiftUI

@Observable
@MainActor
final class LiveActivityManager {
    private(set) var activeActivity: Activity<LaunchAttributes>?
    var trackedLaunchId: Int?

    var isTrackingActive: Bool { activeActivity != nil }

    func startTracking(launch: Launch) {
        guard let launchDate = launch.launchDate else { return }

        // End existing activity first
        if let existing = activeActivity {
            Task {
                await existing.end(nil, dismissalPolicy: .immediate)
            }
        }

        let attributes = LaunchAttributes(
            missionName: launch.name,
            vehicleName: launch.vehicleName,
            providerName: launch.providerName,
            padName: launch.padName,
            locationName: launch.locationName,
            launchId: launch.id
        )

        let initialState = LaunchAttributes.ContentState(
            launchDate: launchDate,
            status: .upcoming,
            statusMessage: "Countdown active"
        )

        do {
            activeActivity = try Activity.request(
                attributes: attributes,
                content: ActivityContent(state: initialState, staleDate: nil),
                pushType: nil
            )
            trackedLaunchId = launch.id
        } catch {
            print("Failed to start Live Activity: \(error)")
        }
    }

    func updateActivity(launchDate: Date, status: LaunchStatus, message: String) {
        guard let activity = activeActivity else { return }
        let updatedState = LaunchAttributes.ContentState(
            launchDate: launchDate,
            status: status,
            statusMessage: message
        )
        Task {
            await activity.update(
                ActivityContent(state: updatedState, staleDate: nil)
            )
        }
    }

    func stopTracking() {
        guard let activity = activeActivity else { return }
        Task {
            await activity.end(nil, dismissalPolicy: .default)
        }
        activeActivity = nil
        trackedLaunchId = nil
    }
}
