import SwiftUI

struct LaunchRowView: View {
    let launch: Launch

    var body: some View {
        HStack(spacing: 12) {
            // Rocket icon
            ZStack {
                Circle()
                    .fill(SpaceTheme.midSurface)
                    .frame(width: 40, height: 40)
                Image(systemName: "rocket.fill")
                    .font(.system(size: 16))
                    .foregroundStyle(SpaceTheme.engineOrange)
            }

            // Mission details
            VStack(alignment: .leading, spacing: 4) {
                Text(launch.name)
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(SpaceTheme.textPrimary)
                    .lineLimit(1)

                HStack(spacing: 8) {
                    Text(launch.vehicleName)
                        .font(SpaceTheme.captionFont)
                        .foregroundStyle(SpaceTheme.textSecondary)

                    if let dateStr = launch.dateStr {
                        Text("\u{2022}")
                            .foregroundStyle(SpaceTheme.textTertiary)
                        Text(dateStr)
                            .font(SpaceTheme.captionFont)
                            .foregroundStyle(SpaceTheme.textTertiary)
                    }
                }
            }

            Spacer()

            // Mini countdown or date
            if let launchDate = launch.launchDate {
                if launchDate > Date() {
                    Text(launchDate, style: .timer)
                        .font(.caption.monospaced())
                        .foregroundStyle(SpaceTheme.neonBlue)
                        .monospacedDigit()
                } else {
                    Text("Launched")
                        .font(.caption)
                        .foregroundStyle(SpaceTheme.successGreen)
                }
            } else {
                Text("TBD")
                    .font(.caption.weight(.medium))
                    .foregroundStyle(SpaceTheme.textTertiary)
            }
        }
        .padding(.vertical, 8)
        .padding(.horizontal, SpaceTheme.cardPadding)
        .background(SpaceTheme.darkSurface)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
