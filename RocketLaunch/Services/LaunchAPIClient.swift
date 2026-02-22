import Foundation

actor LaunchAPIClient {
    static let shared = LaunchAPIClient()

    private let baseURL = "https://fdo.rocketlaunch.live/json/launches/next/5"

    enum APIError: Error, LocalizedError {
        case invalidURL
        case networkError(Error)
        case decodingError(Error)
        case httpError(Int)

        var errorDescription: String? {
            switch self {
            case .invalidURL: "Invalid URL"
            case .networkError(let e): "Network error: \(e.localizedDescription)"
            case .decodingError(let e): "Data error: \(e.localizedDescription)"
            case .httpError(let code): "Server error (\(code))"
            }
        }
    }

    func fetchUpcomingLaunches() async throws -> [Launch] {
        guard let url = URL(string: baseURL) else {
            throw APIError.invalidURL
        }

        let data: Data
        let response: URLResponse
        do {
            (data, response) = try await URLSession.shared.data(from: url)
        } catch {
            throw APIError.networkError(error)
        }

        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            let code = (response as? HTTPURLResponse)?.statusCode ?? 0
            throw APIError.httpError(code)
        }

        do {
            let launchResponse = try JSONDecoder().decode(LaunchResponse.self, from: data)
            return launchResponse.result
        } catch {
            throw APIError.decodingError(error)
        }
    }
}
