import SwiftUI

// Banner shown at the top of an empty time grid
struct NothingBookedBanner: View {
	var body: some View {
		HStack(spacing: 6) {
			Spacer()
			
			Image(.nothingBookedIcon)
				.font(AppFonts.bannerLabel())
				.foregroundStyle(AppColors.listItemText2)
			
			Text("nothing booked yet")
				.font(AppFonts.bannerLabel())
				.foregroundStyle(AppColors.listItemText2)
			
			Spacer()

		}
		.padding(.horizontal, AppLayout.hPadding)
		.padding(.top, AppLayout.contentTopPadding)
		.frame(maxWidth: .infinity, alignment: .center)
	}
}
