import Foundation

// MARK: - MockData
// Assigns DayContent to each day in the visible 7-day strip.
// Modify todayContent to switch between today / today-empty / today-day-off states.
enum MockData {

		static let userName = "malik"

		// ── Helpers ──────────────────────────────────────────────────────────────

		private static func makeDate(offset days: Int, hour: Int, minute: Int) -> Date {
				let cal = Calendar.current
				let today = cal.startOfDay(for: Date())
				let day = cal.date(byAdding: .day, value: days, to: today)!
				return cal.date(bySettingHour: hour, minute: minute, second: 0, of: day)!
		}

		// ── Appointments per day ──────────────────────────────────────────────────

		/// Today's appointments (shown in the "today" state)
		static let todayAppointments: [Appointment] = [
				Appointment(
						id: UUID(),
						clientName: "john jones",
						services: ["buzz cut"],
						startTime: makeDate(offset: 0, hour: 13, minute: 15),
						durationMinutes: 45,
						paymentStatus: .failed
				),
				Appointment(
						id: UUID(),
						clientName: "tony martinez",
						services: ["line up", "beard trim", "razor lineup"],
						startTime: makeDate(offset: 0, hour: 14, minute: 45),
						durationMinutes: 75,
						paymentStatus: nil
				),
				Appointment(
						id: UUID(),
						clientName: "james carter",
						services: ["skin fade", "beard trim"],
						startTime: makeDate(offset: 0, hour: 15, minute: 30),
						durationMinutes: 45,
						paymentStatus: nil
				),
				Appointment(
						id: UUID(),
						clientName: "marcus williams",
						services: ["line up"],
						startTime: makeDate(offset: 0, hour: 17, minute: 0),
						durationMinutes: 30,
						paymentStatus: .noCard
				)
		]

	private static func saturdayAppointments(offset: Int) -> [Appointment] {
		
		return [
			Appointment(
				id: UUID(),
				clientName: "derek thomas",
				services: ["buzz cut", "beard trim"],
				startTime: makeDate(offset: offset, hour: 10, minute: 0),
				durationMinutes: 60,
				paymentStatus: .noCard
			),
			Appointment(
				id: UUID(),
				clientName: "kevin smith",
				services: ["skin fade"],
				startTime: makeDate(offset: offset, hour: 11, minute: 30),
				durationMinutes: 45,
				paymentStatus: nil
			),
			Appointment(
				id: UUID(),
				clientName: "ryan lee",
				services: ["line up", "beard trim"],
				startTime: makeDate(offset: offset, hour: 13, minute: 0),
				durationMinutes: 60,
				paymentStatus: .failed
			)
		]
	}

	private static func sundayAppointments(offset: Int) -> [Appointment] {
		
		return [
			Appointment(
				id: UUID(),
				clientName: "chris green",
				services: ["taper fade"],
				startTime: makeDate(offset: offset, hour: 12, minute: 0),
				durationMinutes: 45,
				paymentStatus: nil
			)
		]
	}

	private static func mondayAppointments(offset: Int) -> [Appointment] {
		return [
			Appointment(
				id: UUID(),
				clientName: "alex rivera",
				services: ["buzz cut"],
				startTime: makeDate(offset: offset, hour: 9, minute: 0),
				durationMinutes: 30,
				paymentStatus: .failed
			),
			Appointment(
				id: UUID(),
				clientName: "sam patel",
				services: ["skin fade", "beard trim"],
				startTime: makeDate(offset: offset, hour: 10, minute: 30),
				durationMinutes: 60,
				paymentStatus: nil
			),
			Appointment(
				id: UUID(),
				clientName: "noah chen",
				services: ["line up"],
				startTime: makeDate(offset: offset, hour: 14, minute: 0),
				durationMinutes: 30,
				paymentStatus: .noCard
			)
		]
	}

		// ── Week offsets relative to today ───────────────────────────────────────
		// Week: SA SU MO TU WE TH FR
		// Today is Wednesday (offset 0). Adjustments:
		//   SA = -4, SU = -3, MO = -2, TU = -1, WE = 0, TH = +1, FR = +2
		// (These are static; the actual calendar offset is computed at runtime.)

		private static var satOffset: Int { dayOffsetFromToday(weekday: 7) }
		private static var sunOffset: Int { dayOffsetFromToday(weekday: 1) }
		private static var monOffset: Int { dayOffsetFromToday(weekday: 2) }

		private static func dayOffsetFromToday(weekday target: Int) -> Int {
				let cal = Calendar.current
				let todayWeekday = cal.component(.weekday, from: Date()) // 1=Sun..7=Sat
				var diff = target - todayWeekday
				// Clamp to [-6, 0] so we always go backward or stay
				if diff > 0 { diff -= 7 }
				return diff
		}

		// ── Public month builder ──────────────────────────────────────────────────

		/// Returns DayInfo for every day in the current month.
		/// Today → todayAppointments
		/// Past days → cycled between appointments / dayOff / empty
		/// Future days → empty or dayOff
		static func monthDays() -> [DayInfo] {
				let cal = Calendar.current
				let today = cal.startOfDay(for: Date())

				let comps = cal.dateComponents([.year, .month], from: today)
				let firstOfMonth = cal.date(from: comps)!
				let daysInMonth = cal.range(of: .day, in: .month, for: today)!.count

				return (0..<daysInMonth).map { offset in
						let date = cal.date(byAdding: .day, value: offset, to: firstOfMonth)!
						let isToday = cal.isDateInToday(date)
						let dayOffset = cal.dateComponents([.day], from: today, to: date).day ?? 0
						let content: DayContent
						if isToday {
							content = [.empty, .dayOff, .appointments(todayAppointments)].randomElement() ?? .appointments(todayAppointments)
						} else if dayOffset > 0 {
								// Past days — cycle through states for variety
								switch offset % 7 {
								case 0: content = .appointments(saturdayAppointments(offset: offset))
								case 1: content = .appointments(sundayAppointments(offset: offset))
								case 2: content = .dayOff
								case 3: content = .empty
								case 4: content = .error
								default: content = .appointments(mondayAppointments(offset: offset))
								}
						} else {
								// Future days
								switch offset % 3 {
								case 0: content = .dayOff
								default: content = .empty
								}
						}
						return DayInfo(id: date, date: date, content: content)
				}
		}

		// ── Legacy 7-day builder (kept for previews) ──────────────────────────────
		static func weekDays() -> [DayInfo] { monthDays() }
}
