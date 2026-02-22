import SwiftUI

struct CountdownTimerView: View {
    let targetDate: Date

    var body: some View {
        if targetDate > Date() {
            Text(targetDate, style: .timer)
                .font(SpaceTheme.countdownFont)
                .foregroundStyle(SpaceTheme.engineOrange)
                .monospacedDigit()
                .contentTransition(.numericText(countsDown: true))
        } else {
            Text("LAUNCHED")
                .font(SpaceTheme.countdownFont)
                .foregroundStyle(SpaceTheme.successGreen)
        }
    }
}
