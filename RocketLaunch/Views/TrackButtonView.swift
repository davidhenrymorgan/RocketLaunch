import SwiftUI

struct TrackButtonView: View {
    let launch: Launch
    @Environment(LiveActivityManager.self) private var manager

    private var isTracking: Bool {
        manager.trackedLaunchId == launch.id
    }

    var body: some View {
        Button {
            if isTracking {
                manager.stopTracking()
            } else {
                manager.startTracking(launch: launch)
            }
        } label: {
            HStack(spacing: 8) {
                Image(systemName: isTracking ? "stop.circle.fill" : "timer")
                Text(isTracking ? "Stop Tracking" : "Track Launch")
                    .fontWeight(.semibold)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 12)
        }
        .buttonStyle(.borderedProminent)
        .tint(isTracking ? SpaceTheme.errorRed : SpaceTheme.engineOrange)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
