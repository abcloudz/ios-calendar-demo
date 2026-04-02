import SwiftUI

// MARK: - Shimmer modifier
struct ShimmerModifier: ViewModifier {
		@State private var phase: CGFloat = 0

		func body(content: Content) -> some View {
				content
						.overlay(
								GeometryReader { geo in
										let w = geo.size.width * 2
										LinearGradient(
												stops: [
														.init(color: .clear,                                location: 0.0),
														.init(color: AppColors.shimmerHighlight.opacity(0.05), location: 0.25),
														.init(color: AppColors.shimmerHighlight.opacity(0.35), location: 0.40),
														.init(color: AppColors.shimmerHighlight.opacity(0.55), location: 0.50),
														.init(color: AppColors.shimmerHighlight.opacity(0.35), location: 0.60),
														.init(color: AppColors.shimmerHighlight.opacity(0.05), location: 0.75),
														.init(color: .clear,                                location: 1.0)
												],
												startPoint: .leading,
												endPoint: .trailing
										)
										.frame(width: w)
										.offset(x: phase * (w + geo.size.width) - w)
								}
									.clipShape(RoundedRectangle(cornerRadius: 16))
						)
						.onAppear {
								withAnimation(
										.linear(duration: 1.4).repeatForever(autoreverses: false)
								) { phase = 1 }
						}
		}
}

extension View {
		func shimmer() -> some View {
				modifier(ShimmerModifier())
		}
}

// MARK: - SkeletonBlock  (reusable shimmer rectangle)
struct SkeletonBlock: View {
		var width: CGFloat?
		var height: CGFloat
		var cornerRadius: CGFloat = 8

		var body: some View {
				RoundedRectangle(cornerRadius: cornerRadius)
						.fill(AppColors.shimmerBase)
						.frame(width: width, height: height)
						.shimmer()
		}
}

// MARK: - SkeletonCircle
struct SkeletonCircle: View {
		var size: CGFloat

		var body: some View {
				Circle()
						.fill(AppColors.shimmerBase)
						.frame(width: size, height: size)
						.shimmer()
		}
}

// MARK: - CalendarSkeletonView
// Matches the structure of the real calendar: header, day strip, time grid stubs
struct CalendarSkeletonView: View {
		var body: some View {
				VStack(alignment: .leading, spacing: 0) {

						// ── Header skeleton ──────────────────────────────────────────
						HStack {
								// Month title pill
								SkeletonBlock(width: 116, height: 36, cornerRadius: 18)
								Spacer()
								// Chevron circle button
								SkeletonCircle(size: 40)
						}
						.padding(.horizontal, AppLayout.hPadding)
						.padding(.top, AppLayout.headerTopPadding)

						// ── Day strip skeleton ───────────────────────────────────────
						HStack(spacing: 4) {
								ForEach(0..<7, id: \.self) { i in
										SkeletonBlock(height: AppLayout.dayStripHeight - 16, cornerRadius: 20)
												.frame(maxWidth: .infinity)
								}
						}
						.padding(.top, AppLayout.headerTopPadding)
						.padding(.horizontal, AppLayout.hPadding)

						// ── Time grid skeleton ───────────────────────────────────────
						ScrollView(.vertical, showsIndicators: false) {
								VStack(spacing: 0) {

										// Row 1 — empty hour
										skeletonTimeRow { Spacer() }

										// Row 2 — single wide card
										skeletonTimeRow {
												SkeletonBlock(height: 72, cornerRadius: 20)
														.overlay(alignment: .topLeading) {
																VStack(alignment: .leading, spacing: 6) {
																		SkeletonBlock(width: 100, height: 9, cornerRadius: 6)
																		SkeletonBlock(width: 140, height: 9, cornerRadius: 6)
																}
																.padding(10)
														}
										}

										// Row 3 — empty
										skeletonTimeRow { Spacer() }

										// Row 4 — two side-by-side cards
										skeletonTimeRow {
												HStack(spacing: AppLayout.cardGap) {
														// Left card with text stubs
														SkeletonBlock(height: 80, cornerRadius: 20)
																.overlay(alignment: .topLeading) {
																		VStack(alignment: .leading, spacing: 6) {
																				SkeletonBlock(width: 60, height: 9, cornerRadius: 6)
																				SkeletonBlock(width: 80, height: 9, cornerRadius: 6)
																		}
																		.padding(10)
																}
														// Right card with badge stub
														SkeletonBlock(height: 80, cornerRadius: 20)
																.overlay(alignment: .topTrailing) {
																		SkeletonBlock(width: 56, height: 18, cornerRadius: 12)
																				.padding(8)
																}
												}
										}

										// Row 5 — empty
										skeletonTimeRow { Spacer() }

										// Row 6 — two floating pill stubs
										skeletonTimeRow {
												VStack(alignment: .leading, spacing: 8) {
														SkeletonBlock(width: 120, height: 14, cornerRadius: 10)
														SkeletonBlock(width: 90, height: 14, cornerRadius: 10)
												}
										}
								}
								.padding(.top, 8)
						}
				}
		}

		// Helper — one time-grid row: time label on left + content on right
		@ViewBuilder
		private func skeletonTimeRow<Content: View>(@ViewBuilder content: () -> Content) -> some View {
				HStack(alignment: .top, spacing: 8) {
						SkeletonBlock(width: AppLayout.timeColumnWidth, height: 10, cornerRadius: 8)
								.padding(.leading, AppLayout.hPadding)
								.padding(.top, 6)
						content()
								.padding(.trailing, AppLayout.hPadding)
				}
				.frame(height: AppLayout.hourHeight, alignment: .top)
		}
}

#Preview {
		CalendarSkeletonView()
				.background(AppColors.background)
				.preferredColorScheme(.dark)
}
