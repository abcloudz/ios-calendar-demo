import SwiftUI

// MARK: - AppointmentCardView
struct AppointmentCardView: View {
    let appointment: Appointment
    let height: CGFloat

    var body: some View {
        ZStack(alignment: .topTrailing) {
            // Card background
            RoundedRectangle(cornerRadius: AppLayout.cardCornerRadius)
                .fill(AppColors.surfaceCard)

            // Card content
            VStack(alignment: .leading, spacing: 3) {
                // Client name + time
                HStack(alignment: .firstTextBaseline) {
                    Text(truncatedName)
                        .font(AppFonts.appointmentName())
												.foregroundStyle(appointment.isPast ? AppColors.primaryCalendarTitle3 : AppColors.textPrimary)
                        .lineLimit(1)

                    Spacer()

                    if appointment.paymentStatus == nil {
                        Text(appointment.formattedStartTime)
                            .font(AppFonts.appointmentTime())
														.foregroundStyle(appointment.isPast ? AppColors.primaryCalendarTitle3 : AppColors.textSecondary)
                    }
                }

                // Services
                if height > 44 {
                    Text(appointment.servicesString)
                        .font(AppFonts.appointmentService())
												.foregroundStyle(appointment.isPast ? AppColors.primaryCalendarTitle3 : AppColors.textSecondary)
                        .lineLimit(height > 64 ? 2 : 1)
                }
            }
            .padding(AppLayout.cardPadding)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)

            // Payment badge
            if let status = appointment.paymentStatus {
							PaymentBadgeView(status: status)
                    .padding(.top, 8)
                    .padding(.trailing, 8)
            }
        }
        .frame(height: height)
        .clipped()
    }

    private var truncatedName: String {
        let limit = 10
        if appointment.clientName.count > limit {
            return String(appointment.clientName.prefix(limit)) + "..."
        }
        return appointment.clientName
    }
}

// MARK: - PaymentBadgeView
struct PaymentBadgeView: View {
	let status: PaymentStatus
	
	var label: String {
		switch status {
		case .failed: return "payment failed"
		case .noCard: return "no card"
		}
	}
	
	var color: Color {
		switch status {
		case .failed: return AppColors.badgeFailed
		case .noCard: return AppColors.badgeNoCard
		}
	}
	
	var bgColor: Color {
		switch status {
		case .failed: return AppColors.badgeFailedDim
		case .noCard: return AppColors.badgeNoCardDim
		}
	}
	
	var body: some View {
		Text(label)
			.font(AppFonts.badge())
			.foregroundStyle(color)
			.padding(.horizontal, 8)
			.padding(.vertical, 4)
			.background {
				RoundedRectangle(cornerRadius: 8)
					.stroke(color, lineWidth: 1)
			}
	}
}

// MARK: - Preview
#Preview {
    VStack {
        AppointmentCardView(
            appointment: MockData.todayAppointments[0],
            height: 56
        )
        AppointmentCardView(
            appointment: MockData.todayAppointments[1],
            height: 90
        )
    }
    .padding()
    .background(AppColors.background)
    .preferredColorScheme(.dark)
}
