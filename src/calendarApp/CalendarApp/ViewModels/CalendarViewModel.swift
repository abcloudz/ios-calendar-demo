import Foundation
import SwiftUI
import Combine

@MainActor
final class CalendarViewModel: ObservableObject {
	
	// MARK: - Published
	@Published var days: [DayInfo] = []
	@Published var selectedDate: Date = Calendar.current.startOfDay(for: Date())
	@Published var viewState: DayViewState = .loading
	@Published var activeTab: TabItem = .calendar
	
	// MARK: - Private
	private let loadDuration: TimeInterval = 0.9
	private var loadTask: Task<Void, Never>?
	
	// MARK: - Init
	init() {
		days = MockData.monthDays()
		selectedDate = Calendar.current.startOfDay(for: Date())
		loadDay(selectedDate, animated: false)
	}
	
	// MARK: - Public
	var selectedDayInfo: DayInfo? {
		days.first { Calendar.current.isDate($0.date, inSameDayAs: selectedDate) }
	}
	
	var isSelectedToday: Bool {
		Calendar.current.isDateInToday(selectedDate)
	}
	
	var showTodayButton: Bool { !isSelectedToday }
	
	var monthName: String {
		let f = DateFormatter()
		f.dateFormat = "MMMM"
		return f.string(from: selectedDate).lowercased()
	}
	
	func select(date: Date) {
		guard !Calendar.current.isDate(date, inSameDayAs: selectedDate) else { return }
		selectedDate = date
		loadDay(date, animated: true)
	}
	
	func goToToday() {
		let today = Calendar.current.startOfDay(for: Date())
		select(date: today)
	}
	
	func retry() {
		loadDay(selectedDate, animated: true)
	}
	
	// MARK: - Private loading
	private func loadDay(_ date: Date, animated: Bool) {
		days = MockData.monthDays()
		loadTask?.cancel()
		if animated { viewState = .loading }
		
		loadTask = Task {
			if animated {
				try? await Task.sleep(nanoseconds: UInt64(loadDuration * 1_000_000_000))
			}
			guard !Task.isCancelled else { return }
			
			let isToday = Calendar.current.isDateInToday(date)
			guard let info = days.first(where: { Calendar.current.isDate($0.date, inSameDayAs: date) }) else {
				viewState = .error
				return
			}
			
			withAnimation(.easeInOut(duration: 0.3)) {
				switch info.content {
				case .appointments(let apts):
					viewState = .appointments(apts, isToday: isToday)
				case .empty:
					viewState = .empty(isToday: isToday)
				case .dayOff:
					viewState = .dayOff(isToday: isToday)
				case .error:
					viewState = .error
				}
			}
		}
	}
}
