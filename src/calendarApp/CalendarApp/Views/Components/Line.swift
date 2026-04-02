//
//  Line.swift
//  CalendarApp
//
//  Created by Alyona Vasilchenko on 01.04.2026.
//
import SwiftUI

struct DashedLine: View {
		var color: Color = AppColors.separator
		var dash: [CGFloat] = [4, 4]

		var body: some View {
				GeometryReader { geo in
						Path { path in
								path.move(to: CGPoint(x: 0, y: 0))
								path.addLine(to: CGPoint(x: geo.size.width, y: 0))
						}
						.stroke(color, style: StrokeStyle(lineWidth: 0.5, dash: dash))
				}
				.frame(height: 0.5)
		}
}
