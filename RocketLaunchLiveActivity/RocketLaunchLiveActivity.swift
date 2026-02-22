import SwiftUI
import WidgetKit
import ActivityKit

struct RocketLaunchLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: LaunchAttributes.self) { context in
            // Lock Screen / Banner presentation
            LockScreenView(context: context)
        } dynamicIsland: { context in
            DynamicIsland {
                // EXPANDED regions (long-press)
                DynamicIslandExpandedRegion(.leading) {
                    VStack(alignment: .leading, spacing: 4) {
                        Image(systemName: "rocket.fill")
                            .font(.title2)
                            .foregroundStyle(.orange)
                        Text(context.attributes.vehicleName)
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                            .lineLimit(1)
                    }
                }

                DynamicIslandExpandedRegion(.trailing) {
                    VStack(alignment: .trailing, spacing: 4) {
                        Text(context.state.status.displayText)
                            .font(.caption.weight(.bold))
                            .foregroundStyle(.orange)
                        Text(context.state.launchDate, style: .timer)
                            .font(.system(.title3, design: .monospaced))
                            .foregroundStyle(.white)
                            .monospacedDigit()
                    }
                }

                DynamicIslandExpandedRegion(.center) {
                    Text(context.attributes.missionName)
                        .font(.headline)
                        .lineLimit(1)
                }

                DynamicIslandExpandedRegion(.bottom) {
                    HStack {
                        HStack(spacing: 4) {
                            Image(systemName: "location.fill")
                                .font(.caption2)
                            Text(context.attributes.padName)
                                .font(.caption)
                        }
                        Spacer()
                        Text(context.state.statusMessage)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
            } compactLeading: {
                // Compact leading: rocket icon
                Image(systemName: "rocket.fill")
                    .foregroundStyle(.orange)
            } compactTrailing: {
                // Compact trailing: live countdown
                Text(context.state.launchDate, style: .timer)
                    .font(.system(.caption, design: .monospaced))
                    .foregroundStyle(.orange)
                    .monospacedDigit()
            } minimal: {
                // Minimal: just the rocket
                Image(systemName: "rocket.fill")
                    .foregroundStyle(.orange)
            }
        }
    }
}
