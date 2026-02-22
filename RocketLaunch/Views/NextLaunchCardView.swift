import SwiftUI

struct NextLaunchCardView: View {
    let launch: Launch

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Status badge row
            HStack {
                Image(systemName: "circle.fill")
                    .font(.caption2)
                    .foregroundStyle(SpaceTheme.successGreen)
                Text("NEXT LAUNCH")
                    .font(SpaceTheme.captionFont)
                    .foregroundStyle(SpaceTheme.textSecondary)
                    .tracking(2)
                Spacer()
                Image(systemName: "rocket.fill")
                    .foregroundStyle(SpaceTheme.engineOrange)
            }

            // Mission name
            Text(launch.name)
                .font(SpaceTheme.missionFont)
                .foregroundStyle(SpaceTheme.textPrimary)
                .lineLimit(2)

            // Vehicle + Provider
            HStack {
                Label(launch.vehicleName, systemImage: "airplane")
                Spacer()
                Label(launch.providerName, systemImage: "building.2")
            }
            .font(SpaceTheme.detailFont)
            .foregroundStyle(SpaceTheme.textSecondary)

            // Countdown
            if let launchDate = launch.launchDate {
                CountdownTimerView(targetDate: launchDate)
            } else {
                Text("Launch time TBD")
                    .font(SpaceTheme.countdownFont)
                    .foregroundStyle(SpaceTheme.neonBlue)
            }

            // Pad + Location
            HStack {
                Image(systemName: "location.fill")
                    .foregroundStyle(SpaceTheme.neonBlue)
                Text("\(launch.padName) \u{2022} \(launch.locationName)")
                    .font(SpaceTheme.captionFont)
                    .foregroundStyle(SpaceTheme.textSecondary)
                    .lineLimit(1)
            }

            // Weather (if available)
            if let weather = launch.weatherSummary, !weather.isEmpty {
                HStack {
                    Image(systemName: "cloud.fill")
                        .foregroundStyle(SpaceTheme.skyBlue)
                    Text(weather)
                        .font(SpaceTheme.captionFont)
                        .foregroundStyle(SpaceTheme.textTertiary)
                        .lineLimit(1)
                }
            }

            // Track button
            TrackButtonView(launch: launch)
        }
        .padding(SpaceTheme.cardPadding)
        .background(SpaceTheme.cardGradient)
        .clipShape(RoundedRectangle(cornerRadius: SpaceTheme.cornerRadius))
        .overlay(
            RoundedRectangle(cornerRadius: SpaceTheme.cornerRadius)
                .stroke(SpaceTheme.engineOrange.opacity(0.3), lineWidth: 1)
        )
    }
}
