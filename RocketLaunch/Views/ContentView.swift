import SwiftUI

struct ContentView: View {
    @Environment(LaunchViewModel.self) private var viewModel
    @Environment(LocationManager.self) private var locationManager

    var body: some View {
        NavigationStack {
            ZStack {
                SpaceTheme.deepSpace.ignoresSafeArea()

                ScrollView {
                    VStack(spacing: SpaceTheme.cardSpacing) {
                        if viewModel.isLoading && viewModel.launches.isEmpty {
                            loadingView
                        } else if let error = viewModel.errorMessage, viewModel.launches.isEmpty {
                            errorView(error)
                        } else {
                            if let next = viewModel.nextLaunch {
                                NextLaunchCardView(launch: next)
                                DirectionCompassView(launch: next)
                            }

                            LaunchListView(
                                launches: Array(viewModel.launches.dropFirst())
                            )
                        }
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 32)
                }
                .refreshable {
                    await viewModel.fetchLaunches()
                }
            }
            .navigationTitle("Space Coast Countdown")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    HStack(spacing: 6) {
                        Image(systemName: "rocket.fill")
                            .foregroundStyle(SpaceTheme.engineOrange)
                        Text("Space Coast Countdown")
                            .font(.headline)
                            .foregroundStyle(SpaceTheme.textPrimary)
                    }
                }
            }
        }
        .task {
            await viewModel.fetchLaunches()
            viewModel.startAutoRefresh()
            locationManager.requestPermission()
        }
    }

    // MARK: - Subviews

    private var loadingView: some View {
        VStack(spacing: 16) {
            ProgressView()
                .tint(SpaceTheme.engineOrange)
                .scaleEffect(1.5)
            Text("Fetching launch data...")
                .font(SpaceTheme.detailFont)
                .foregroundStyle(SpaceTheme.textSecondary)
        }
        .padding(.top, 120)
    }

    @ViewBuilder
    private func errorView(_ message: String) -> some View {
        VStack(spacing: 16) {
            Image(systemName: "exclamationmark.triangle.fill")
                .font(.system(size: 48))
                .foregroundStyle(SpaceTheme.warningYellow)

            Text("Unable to load launches")
                .font(.headline)
                .foregroundStyle(SpaceTheme.textPrimary)

            Text(message)
                .font(SpaceTheme.detailFont)
                .foregroundStyle(SpaceTheme.textSecondary)
                .multilineTextAlignment(.center)

            Button {
                Task { await viewModel.fetchLaunches() }
            } label: {
                HStack {
                    Image(systemName: "arrow.clockwise")
                    Text("Retry")
                }
                .fontWeight(.semibold)
                .padding(.horizontal, 24)
                .padding(.vertical, 12)
            }
            .buttonStyle(.borderedProminent)
            .tint(SpaceTheme.engineOrange)
        }
        .padding(.top, 100)
    }
}
