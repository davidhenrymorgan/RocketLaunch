import Foundation

extension Date {
    var countdownComponents: (days: Int, hours: Int, minutes: Int, seconds: Int)? {
        let now = Date()
        guard self > now else { return nil }
        let interval = self.timeIntervalSince(now)
        let totalSeconds = Int(interval)
        let days = totalSeconds / 86400
        let hours = (totalSeconds % 86400) / 3600
        let minutes = (totalSeconds % 3600) / 60
        let seconds = totalSeconds % 60
        return (days, hours, minutes, seconds)
    }

    var shortCountdownString: String {
        guard let c = countdownComponents else { return "T-0" }
        if c.days > 0 {
            return String(format: "%dd %dh %dm", c.days, c.hours, c.minutes)
        }
        return String(format: "%dh %dm %ds", c.hours, c.minutes, c.seconds)
    }
}
