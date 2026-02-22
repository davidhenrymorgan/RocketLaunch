import SwiftUI

@Observable
@MainActor
final class LaunchViewModel {
    var launches: [Launch] = []
    var isLoading = false
    var errorMessage: String?

    var nextLaunch: Launch? { launches.first }

    private var refreshTimer: Timer?

    func fetchLaunches() async {
        isLoading = true
        errorMessage = nil
        do {
            let fetched = try await LaunchAPIClient.shared.fetchUpcomingLaunches()
            launches = fetched.sorted {
                ($0.launchDate ?? .distantFuture) < ($1.launchDate ?? .distantFuture)
            }
        } catch {
            errorMessage = error.localizedDescription
        }
        isLoading = false
    }

    func startAutoRefresh() {
        refreshTimer?.invalidate()
        refreshTimer = Timer.scheduledTimer(withTimeInterval: 300, repeats: true) { [weak self] _ in
            guard let self else { return }
            Task { @MainActor in
                await self.fetchLaunches()
            }
        }
    }

    func stopAutoRefresh() {
        refreshTimer?.invalidate()
        refreshTimer = nil
    }
}
