import SwiftUI

// MARK: - Payment Status
enum PaymentStatus {
    case failed
    case noCard
}

// MARK: - Appointment
struct Appointment: Identifiable {
	let id: UUID
	let clientName: String
	let services: [String]
	let startTime: Date
	let durationMinutes: Int
	let paymentStatus: PaymentStatus?
	
	var endTime: Date {
		startTime.addingTimeInterval(TimeInterval(durationMinutes * 60))
	}
	
	var formattedStartTime: String {
		let f = DateFormatter()
		f.dateFormat = "h:mm a"
		return f.string(from: startTime).lowercased()
	}
	
	var servicesString: String {
		services.joined(separator: " • ")
	}
	
	var isPast: Bool {
		return endTime < Date()
	}
}

// MARK: - Day Content
enum DayContent {
    case appointments([Appointment])
    case empty
    case dayOff
    case error
}

// MARK: - Day Info (for strip)
struct DayInfo: Identifiable {
    let id: Date
    let date: Date
    let content: DayContent

    var appointmentCount: Int {
        if case .appointments(let apts) = content { return apts.count }
        return 0
    }

    var isDayOff: Bool {
        if case .dayOff = content { return true }
        return false
    }

    var isError: Bool {
        if case .error = content { return true }
        return false
    }
}

// MARK: - View State (what the main content area shows)
enum DayViewState: Equatable {
    case loading
    case error
    case appointments([Appointment], isToday: Bool)
    case empty(isToday: Bool)
    case dayOff(isToday: Bool)

    static func == (lhs: DayViewState, rhs: DayViewState) -> Bool {
        switch (lhs, rhs) {
        case (.loading, .loading): return true
        case (.error, .error): return true
        case (.appointments(_, let a), .appointments(_, let b)): return a == b
        case (.empty(let a), .empty(let b)): return a == b
        case (.dayOff(let a), .dayOff(let b)): return a == b
        default: return false
        }
    }
}

// MARK: - Tab Item
enum TabItem: CaseIterable {
    case today, calendar, clients, payouts

    var label: String {
        switch self {
        case .today:    return "today"
        case .calendar: return CalendarHelper.currentMonthName
        case .clients:  return "clients"
        case .payouts:  return "payouts"
        }
    }

    var icon: ImageResource? {
        switch self {
				case .today:    return .homeTabIcon
        case .calendar: return .calendarTabIcon
				case .clients:  return .clientsTabIcon
				case .payouts:  return .paymentsTabIcon
        }
    }
}
