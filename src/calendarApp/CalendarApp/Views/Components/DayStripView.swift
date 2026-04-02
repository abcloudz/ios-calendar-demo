import SwiftUI

// MARK: - DayStripView
struct DayStripView: View {
	let days: [DayInfo]
	let selectedDate: Date
	let onSelect: (Date) -> Void
	
	var body: some View {
		ScrollViewReader { proxy in
			ScrollView(.horizontal, showsIndicators: false) {
				HStack(spacing: 0) {
					ForEach(days) { info in
						DayStripCell(
							info: info,
							isSelected: Calendar.current.isDate(info.date, inSameDayAs: selectedDate),
							isToday: Calendar.current.isDateInToday(info.date)
						)
						.frame(width: 48)
						.onTapGesture { onSelect(info.date) }
					}
				}
			}
			.frame(height: AppLayout.dayStripHeight)
			.background(AppColors.primarySurfaceBG)
		}
	}
}

// MARK: - DayStripCell
private struct DayStripCell: View {
	let info: DayInfo
	let isSelected: Bool
	let isToday: Bool
	
	private var isPast: Bool {
		Calendar.current.compare(info.date, to: Date(), toGranularity: .day) == .orderedAscending
	}
	
	private var dayName: String {
		let f = DateFormatter()
		f.dateFormat = "EEE"
		return f.string(from: info.date).prefix(2).uppercased()
	}
	
	private var dateNumber: String {
		let f = DateFormatter()
		f.dateFormat = "d"
		return f.string(from: info.date)
	}
	
	var body: some View {
		VStack(spacing: 6) {
			// Day name (SA, SU, MO…)
			Text(dayName)
				.font(AppFonts.dayName())
				.foregroundStyle(isPast ? AppColors.primaryCalendarTitle3 : AppColors.textPrimary)
			
			// Date number
			Text(dateNumber)
				.font(AppFonts.dateNumber())
				.foregroundStyle(isPast ? AppColors.primaryCalendarTitle3 : AppColors.textPrimary)
			
			// Indicator below date
			indicator
				.frame(height: 14)
		}
		.frame(maxWidth: .infinity)
		.padding(.vertical, 8)
		.background {
			if isSelected {
				RoundedRectangle(cornerRadius: 14)
					.stroke(AppColors.primaryCalendarOutline, lineWidth: 1.2)
			}
		}
	}
	
	@ViewBuilder
	private var indicator: some View {
		if info.isDayOff {
			Image(.calendarMoonIcon)
				.font(.system(size: 9, weight: .regular))
				.foregroundStyle(isPast ? AppColors.primaryCalendarTitle4 : AppColors.primaryCalendarTitle2)
		} else if info.appointmentCount > 0 {
			Text("\(info.appointmentCount)")
				.font(AppFonts.appointmentCount())
				.foregroundStyle(isPast ? AppColors.primaryCalendarTitle4 : AppColors.primaryCalendarTitle2)
		} else {
			Color.clear
		}
	}
}

// MARK: - Preview
#Preview {
	DayStripView(
		days: MockData.weekDays(),
		selectedDate: Date(),
		onSelect: { _ in }
	)
	.background(AppColors.background)
	.preferredColorScheme(.dark)
}
