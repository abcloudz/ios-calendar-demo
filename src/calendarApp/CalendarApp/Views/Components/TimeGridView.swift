import SwiftUI

// MARK: - Layout result for a single appointment card
private struct CardLayout {
    let appointment: Appointment
    let column: Int
    let columnCount: Int
}

// MARK: - TimeGridView
struct TimeGridView: View {
    let appointments: [Appointment]
    let isToday: Bool

    @State private var currentTime: Date = Date()
    @State private var timer: Timer?

    private let startHour = AppLayout.gridStartHour
    private let endHour   = AppLayout.gridEndHour
    private let hourH     = AppLayout.hourHeight
	  private let timeColW: CGFloat  = 68

    private var totalHeight: CGFloat {
        CGFloat(endHour - startHour) * hourH
    }

    var body: some View {
        ScrollViewReader { proxy in
            ScrollView(.vertical, showsIndicators: false) {
                ZStack(alignment: .topLeading) {
                    // Hour rows + dividers
                    VStack(spacing: 0) {
											Spacer()
												.frame(height: 20)
											
                        ForEach(startHour..<endHour, id: \.self) { hour in
                            HourRow(hour: hour)
                                .frame(height: hourH)
                                .id(hour)
                        }
                    }

                    // Appointment cards
                    GeometryReader { geo in
                        let availW = geo.size.width - timeColW
                        let layouts = computeLayout(appointments)

                        ForEach(Array(layouts.enumerated()), id: \.offset) { _, layout in
                            let cardW = (availW - CGFloat(layout.columnCount - 1) * AppLayout.cardGap) / CGFloat(layout.columnCount)
                            let xOff  = timeColW + CGFloat(layout.column) * (cardW + AppLayout.cardGap)
                            let yOff  = yOffset(for: layout.appointment.startTime)
                            let h     = cardHeight(for: layout.appointment.durationMinutes)

                            AppointmentCardView(appointment: layout.appointment, height: h)
                                .frame(width: cardW)
                                .offset(x: xOff, y: yOff)
                        }
                    }
                    .frame(height: totalHeight)

                    // Current time indicator (today only)
                    if isToday {
                        let yPos = yOffset(for: currentTime)
                        CurrentTimeIndicatorView(currentTime: currentTime)
                            .offset(y: yPos)
                    }
                }
                .padding(.top, 8)
            }
            .onAppear {
                currentTime = Date()
                if isToday {
                    timer = Timer.scheduledTimer(withTimeInterval: 30, repeats: true) { _ in
                        currentTime = Date()
                    }
                    // Scroll to current time
                    let scrollHour = max(startHour, Calendar.current.component(.hour, from: currentTime) - 1)
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                        withAnimation { proxy.scrollTo(scrollHour, anchor: .top) }
                    }
                }
            }
            .onDisappear {
                timer?.invalidate()
                timer = nil
            }
        }
    }

    // MARK: - Geometry helpers
    private func yOffset(for date: Date) -> CGFloat {
        let cal = Calendar.current
        let h = cal.component(.hour, from: date)
        let m = cal.component(.minute, from: date)
        let total = CGFloat(h - startHour) + CGFloat(m) / 60.0
        return total * hourH + 8 // +8 for top padding
    }

    private func cardHeight(for minutes: Int) -> CGFloat {
        let h = CGFloat(minutes) / 60.0 * hourH
        return max(h - AppLayout.cardGap, 36)
    }

    // MARK: - Overlap layout algorithm
    private func computeLayout(_ apts: [Appointment]) -> [CardLayout] {
        let sorted = apts.sorted { $0.startTime < $1.startTime }
        var columns: [Date] = []          // end time of last appt in each column
        var assignments: [(Appointment, Int)] = []

        for apt in sorted {
            var placed = false
            for i in 0..<columns.count {
                if apt.startTime >= columns[i] {
                    columns[i] = apt.endTime
                    assignments.append((apt, i))
                    placed = true
                    break
                }
            }
            if !placed {
                columns.append(apt.endTime)
                assignments.append((apt, columns.count - 1))
            }
        }

        // For each appt, compute how many columns overlap with it
        return assignments.map { (apt, col) in
            var maxCols = col + 1
            for (other, otherCol) in assignments {
                if apt.startTime < other.endTime && apt.endTime > other.startTime {
                    maxCols = max(maxCols, otherCol + 1)
                }
            }
            return CardLayout(appointment: apt, column: col, columnCount: maxCols)
        }
    }
}

// MARK: - HourRow
private struct HourRow: View {
	let hour: Int
	
	private var timeLabel: String {
		let h = hour % 12 == 0 ? 12 : hour % 12
		return "\(h)"
	}
	
	private var timeSuffixLabel: String {
		let suffix = hour < 12 ? "am" : "pm"
		return "\(suffix)"
	}
	
	var body: some View {
		HStack(spacing: 0) {
			Text(timeLabel)
				.font(AppFonts.timeLabel())
				.foregroundStyle(AppColors.pickerTextList2)
				.frame(width: AppLayout.timeColumnWidth, alignment: .trailing)
				.padding(.leading, AppLayout.hPadding)
			
			Text(timeSuffixLabel)
				.font(AppFonts.timeSuffix())
				.foregroundStyle(AppColors.pickerTimeFormat)
				.frame(width: AppLayout.timeSuffixColumnWidth, alignment: .trailing)
				.padding(.top, 4)
			
			Spacer()
				.frame(width: 8)
			
			HStack {
				Spacer()
				
				DashedLine()
					.padding(.trailing, AppLayout.hPadding)
					.foregroundStyle(AppColors.surfaceLine)
				
				Spacer()
			}
		}
		.frame(maxHeight: .infinity, alignment: .top)
	}
}

// MARK: - Preview
#Preview {
    TimeGridView(appointments: MockData.todayAppointments, isToday: true)
        .background(AppColors.background)
        .preferredColorScheme(.dark)
}
