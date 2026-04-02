import SwiftUI

struct ErrorStateView: View {
    let onRetry: () -> Void

    var body: some View {
        VStack(spacing: 12) {
            Text("something went wrong")
                .font(AppFonts.errorTitle())
                .foregroundStyle(AppColors.textPrimary)
                .multilineTextAlignment(.center)

            Text("check your connection and try again")
                .font(AppFonts.errorSubtitle())
                .foregroundStyle(AppColors.textSecondary)
                .multilineTextAlignment(.center)

            Button(action: onRetry) {
                Text("try again")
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
    ErrorStateView(onRetry: {})
        .background(AppColors.background)
        .preferredColorScheme(.dark)
}
