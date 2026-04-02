import SwiftUI

// MARK: - CurrentTimeIndicatorView
// A green pill showing current time + a full-width green line.
// Positioned absolutely in the time grid.
struct CurrentTimeIndicatorView: View {
    let currentTime: Date

    var timeString: String {
        let f = DateFormatter()
        f.dateFormat = "h:mm a"
        return f.string(from: currentTime).lowercased()
    }

    var body: some View {
        HStack(spacing: 0) {
            // Pill
            Text(timeString)
                .font(AppFonts.timeIndicator())
                .foregroundStyle(AppColors.accentGreenDim)
								.padding(.vertical, 3)
								.frame(width: 64, height: 22, alignment: .center)
								.background(AppColors.accentGreen, in: Capsule())

            // Line
            Rectangle()
                .fill(AppColors.accentGreen)
                .frame(height: 2)
        }
    }
}

#Preview {
    CurrentTimeIndicatorView(currentTime: Date())
        .background(AppColors.background)
        .preferredColorScheme(.dark)
}
