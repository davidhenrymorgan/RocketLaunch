import SwiftUI

@main
struct RocketLaunchApp: App {
    @State private var viewModel = LaunchViewModel()
    @State private var liveActivityManager = LiveActivityManager()
    @State private var locationManager = LocationManager()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(viewModel)
                .environment(liveActivityManager)
                .environment(locationManager)
                .preferredColorScheme(.dark)
        }
    }
}
