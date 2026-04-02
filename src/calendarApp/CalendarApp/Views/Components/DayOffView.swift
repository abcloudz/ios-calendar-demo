import SwiftUI

struct DayOffView: View {
    let isToday: Bool
    let userName: String
    let onUpdateHours: () -> Void

    private var subtitle: String {
        isToday
            ? "enjoy your day off!"
            : "hope it will be a good one \(userName)"
    }

    var body: some View {
        VStack(spacing: 10) {
            Text("day off")
                .font(AppFonts.stateTitle())
                .foregroundStyle(AppColors.textPrimary)

            Text(subtitle)
                .font(AppFonts.stateSubtitle())
                .foregroundStyle(AppColors.textSecondary)
                .multilineTextAlignment(.center)

            Button(action: onUpdateHours) {
                Text("update hours")
                    .font(AppFonts.buttonLabel())
                    .foregroundStyle(AppColors.textPrimary)
                    .padding(.horizontal, 32)
                    .padding(.vertical, 14)
                    .background(AppColors.surfaceCard, in: Capsule())
            }
            .padding(.top, 8)
        }
        .padding(.horizontal, AppLayout.hPadding)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    VStack {
        DayOffView(isToday: true, userName: MockData.userName, onUpdateHours: {})
        Divider()
        DayOffView(isToday: false, userName: MockData.userName, onUpdateHours: {})
    }
    .background(AppColors.background)
    .preferredColorScheme(.dark)
}
