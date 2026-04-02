//
//  CalendarAppApp.swift
//  CalendarApp
//
//  Created by Alyona Vasilchenko on 01.04.2026.
//

import SwiftUI

@main
struct CalendarApp: App {
	var body: some Scene {
		WindowGroup {
			CalendarDayView()
				.preferredColorScheme(.dark)
		}
	}
}
