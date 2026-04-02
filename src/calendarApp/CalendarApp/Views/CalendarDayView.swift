import SwiftUI

// MARK: - CalendarDayView  (top-level calendar screen)
struct CalendarDayView: View {
    @StateObject private var vm = CalendarViewModel()

    var body: some View {
        ZStack(alignment: .bottom) {
            AppColors.background.ignoresSafeArea()

            VStack(spacing: 0) {
                // ── Main content ─────────────────────────────────────────
                if case .loading = vm.viewState {
                    // Skeleton fills the whole area (no header/strip yet)
                    CalendarSkeletonView()
                        .transition(.opacity)
                } else if case .error = vm.viewState {
                    // Error: full-screen, no header/strip
                    ErrorStateView(onRetry: { vm.retry() })
                        .transition(.opacity)
                } else {
                    // All content states share header + day strip
                    VStack(spacing: 0) {
                        CalendarHeaderView(
                            monthName: vm.monthName,
                            showTodayButton: vm.showTodayButton,
                            onTodayTap: { vm.goToToday() }
                        )

                        DayStripView(
                            days: vm.days,
                            selectedDate: vm.selectedDate,
                            onSelect: { vm.select(date: $0) }
                        )

                        contentArea
                    }
                    .transition(.opacity)
                }

                // ── Tab bar ──────────────────────────────────────────────
                BottomTabBarView(activeTab: $vm.activeTab)
            }
        }
        .animation(.easeInOut(duration: 0.25), value: stateKey)
        .preferredColorScheme(.dark)
    }

    // A stable key so SwiftUI knows when to animate state changes
    private var stateKey: String {
        switch vm.viewState {
        case .loading:           return "loading"
        case .error:             return "error"
        case .appointments(_, let t): return "apts-\(t)"
        case .empty(let t):      return "empty-\(t)"
        case .dayOff(let t):     return "dayoff-\(t)"
        }
    }

    @ViewBuilder
    private var contentArea: some View {
        switch vm.viewState {
        case .loading, .error:
            EmptyView()

        case .appointments(let apts, let isToday):
            TimeGridView(appointments: apts, isToday: isToday)

        case .empty(let isToday):
            VStack(spacing: 0) {
                NothingBookedBanner()
                TimeGridView(appointments: [], isToday: isToday)
            }

        case .dayOff(let isToday):
            DayOffView(
                isToday: isToday,
                userName: MockData.userName,
                onUpdateHours: {}
            )
        }
    }
}

// MARK: - CalendarHeaderView
private struct CalendarHeaderView: View {
	let monthName: String
	let showTodayButton: Bool
	let onTodayTap: () -> Void
	
	var body: some View {
		HStack(alignment: .center) {
			Text(monthName)
				.font(AppFonts.monthTitle())
				.foregroundStyle(AppColors.mainTitle)
			
			Spacer()
			
			if showTodayButton {
				Button(action: onTodayTap) {
					Text("today")
						.font(AppFonts.todayPill())
						.foregroundStyle(AppColors.textButton)
						.padding(.horizontal, 16)
						.padding(.vertical, 12)
						.background(AppColors.surfacePill, in: Capsule())
				}
				.transition(.scale.combined(with: .opacity))
			}
			
			// Dropdown chevron (decorative — month picker not required)
			Image(.downButton)
				.frame(width: 40, height: 40)
		}
		.padding(.horizontal, AppLayout.hPadding)
		.padding(.top, AppLayout.headerTopPadding)
		.padding(.bottom, AppLayout.headerBottomPadding)
		.animation(.spring(response: 0.3), value: showTodayButton)
	}
}

// MARK: - Previews
#Preview("today") {
    CalendarDayView()
}

#Preview("skeleton") {
    ZStack(alignment: .bottom) {
        AppColors.background.ignoresSafeArea()
        VStack(spacing: 0) {
            CalendarSkeletonView()
            BottomTabBarView(activeTab: .constant(.calendar))
        }
    }
    .preferredColorScheme(.dark)
}

#Preview("error") {
    ZStack(alignment: .bottom) {
        AppColors.background.ignoresSafeArea()
        VStack(spacing: 0) {
            ErrorStateView(onRetry: {})
            BottomTabBarView(activeTab: .constant(.calendar))
        }
    }
    .preferredColorScheme(.dark)
}

#Preview("day off – today") {
	ZStack(alignment: .bottom) {
		AppColors.background.ignoresSafeArea()
		VStack(spacing: 0) {
			CalendarHeaderView(monthName: CalendarHelper.currentMonthName, showTodayButton: false, onTodayTap: {})
			
			DayStripView(days: MockData.weekDays(), selectedDate: Date(), onSelect: { _ in })
				.padding(.horizontal, AppLayout.hPadding)
			
			DayOffView(isToday: true, userName: MockData.userName, onUpdateHours: {})
			
			BottomTabBarView(activeTab: .constant(.calendar))
		}
	}
	.preferredColorScheme(.dark)
}

#Preview("day off – future") {
    let days = MockData.weekDays()
    let future = Calendar.current.date(byAdding: .day, value: 2, to: Date())!
    return ZStack(alignment: .bottom) {
        AppColors.background.ignoresSafeArea()
        VStack(spacing: 0) {
            CalendarHeaderView(monthName: "april", showTodayButton: true, onTodayTap: {})
            DayStripView(days: days, selectedDate: future, onSelect: { _ in })
                .padding(.horizontal, AppLayout.hPadding)
            DayOffView(isToday: false, userName: MockData.userName, onUpdateHours: {})
            BottomTabBarView(activeTab: .constant(.calendar))
        }
    }
    .preferredColorScheme(.dark)
}

#Preview("future empty") {
    let days = MockData.weekDays()
    let future = Calendar.current.date(byAdding: .day, value: 1, to: Date())!
    return ZStack(alignment: .bottom) {
        AppColors.background.ignoresSafeArea()
        VStack(spacing: 0) {
            CalendarHeaderView(monthName: "april", showTodayButton: true, onTodayTap: {})
            DayStripView(days: days, selectedDate: future, onSelect: { _ in })
                .padding(.horizontal, AppLayout.hPadding)
            NothingBookedBanner()
            TimeGridView(appointments: [], isToday: false)
            BottomTabBarView(activeTab: .constant(.calendar))
        }
    }
    .preferredColorScheme(.dark)
}
