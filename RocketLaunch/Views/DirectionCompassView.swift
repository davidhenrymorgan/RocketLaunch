import SwiftUI

struct DirectionCompassView: View {
    let launch: Launch
    @Environment(LocationManager.self) private var locationManager

    var body: some View {
        let bearing = locationManager.bearingToPad(named: launch.padName)
        let directionText = locationManager.directionTextToPad(named: launch.padName)

        if let bearing, let directionText {
            HStack(spacing: 12) {
                // Compass arrow rotated to bearing relative to user heading
                ZStack {
                    Circle()
                        .fill(SpaceTheme.midSurface)
                        .frame(width: 44, height: 44)
                    Image(systemName: "location.north.fill")
                        .font(.title3)
                        .foregroundStyle(SpaceTheme.neonBlue)
                        .rotationEffect(.degrees(bearing - (locationManager.userHeading ?? 0)))
                }

                VStack(alignment: .leading, spacing: 2) {
                    Text(directionText)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(SpaceTheme.neonBlue)
                    Text("Direction to \(launch.padName)")
                        .font(SpaceTheme.captionFont)
                        .foregroundStyle(SpaceTheme.textTertiary)
                }

                Spacer()

                Text(DirectionCalculator.cardinalDirection(degrees: bearing))
                    .font(SpaceTheme.captionFont)
                    .foregroundStyle(SpaceTheme.textSecondary)
            }
            .padding(SpaceTheme.cardPadding)
            .background(SpaceTheme.darkSurface)
            .clipShape(RoundedRectangle(cornerRadius: SpaceTheme.cornerRadius))
        }
    }
}
