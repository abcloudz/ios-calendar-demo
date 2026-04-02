//
//  CalendarHelper.swift
//  CalendarApp
//
//  Created by Alyona Vasilchenko on 01.04.2026.
//

import Foundation


struct CalendarHelper {
	static var currentMonthName: String {
		let calendar = Calendar.current
		let today = calendar.startOfDay(for: Date())
		let f = DateFormatter()
		f.dateFormat = "MMMM"
		return f.string(from: today).lowercased()
	}
}
