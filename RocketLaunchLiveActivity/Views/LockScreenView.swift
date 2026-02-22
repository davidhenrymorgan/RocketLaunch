import SwiftUI
import WidgetKit
import ActivityKit

struct LockScreenView: View {
    let context: ActivityViewContext<LaunchAttributes>

    var body: some View {
        VStack(spacing: 8) {
            // Top row: mission info + status
            HStack(alignment: .top) {
                HStack(spacing: 8) {
                    Image(systemName: "rocket.fill")
                        .font(.title3)
                        .foregroundStyle(.orange)

                    VStack(alignment: .leading, spacing: 2) {
                        Text(context.attributes.missionName)
                            .font(.headline)
                            .lineLimit(1)
                        Text(context.attributes.vehicleName)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }

                Spacer()

                VStack(alignment: .trailing, spacing: 2) {
                    Text(context.state.status.displayText)
                        .font(.caption.weight(.bold))
                        .foregroundStyle(.orange)
                    Text(context.attributes.providerName)
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
            }

            // Big countdown timer
            Text(context.state.launchDate, style: .timer)
                .font(.system(.largeTitle, design: .monospaced).weight(.bold))
                .foregroundStyle(.orange)
                .monospacedDigit()
                .contentTransition(.numericText(countsDown: true))

            // Bottom row: pad + status message
            HStack {
                HStack(spacing: 4) {
                    Image(systemName: "location.fill")
                        .font(.caption2)
                        .foregroundStyle(.blue)
                    Text(context.attributes.padName)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                Text(context.state.statusMessage)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .padding()
        .activityBackgroundTint(.black)
        .activitySystemActionForegroundColor(.orange)
    }
}
