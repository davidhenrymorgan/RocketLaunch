import SwiftUI

struct LaunchListView: View {
    let launches: [Launch]

    var body: some View {
        if !launches.isEmpty {
            VStack(alignment: .leading, spacing: 8) {
                Text("UPCOMING")
                    .font(SpaceTheme.captionFont)
                    .foregroundStyle(SpaceTheme.textTertiary)
                    .tracking(2)
                    .padding(.top, 8)

                ForEach(launches) { launch in
                    LaunchRowView(launch: launch)
                }
            }
        }
    }
}
