import SwiftUI

// MARK: - Colors
enum AppColors {
	// Backgrounds
	static let background       = Color(hex: "#121212")
	static let surfaceCard      = Color(hex: "#1C1C1E")
	static let surfaceSecondary = Color(hex: "#2C2C2E")
	static let surfacePill      = Color(hex: "#1C1C1C").opacity(0.75)
	static let surfaceLine      = Color(hex: "#1C1C1C")
	static let primarySurfaceBG = Color(hex: "#121212")
	
	
	// Text
	static let mainTitle             = Color(hex: "#FDFDFD")
	static let textPrimary           = Color(hex: "#F4F4F4")
	static let textSecondary         = Color(hex: "#8E8E93")
	static let textTertiary          = Color(hex: "#F4F4F4")
	static let primaryCalendarTitle2 = Color(hex: "#929292")
	static let primaryCalendarTitle3 = Color(hex: "#4D4D4D")
	static let primaryCalendarTitle4 = Color(hex: "#393939")
	static let textButton            = Color(hex: "#FBFBFB")
	static let listItemText2         = Color(hex: "#9B9B9B")
	static let pickerTextList2       = Color(hex: "#DDDDDD")
	static let pickerTimeFormat      = Color(hex: "#6A6A6A")
	
	// Border
	static let primaryCalendarOutline = Color(hex: "#2F2F2F")
	
	// Accent
	static let accentGreen      = Color(hex: "#659075")
	static let accentGreenDim   = Color(hex: "#0A130E")
	
	// Badges
	static let badgeFailed      = Color(hex: "#793235")
	static let badgeFailedDim   = Color(hex: "#FF453A").opacity(0.18)
	static let badgeNoCard      = Color(hex: "#DA740A")
	static let badgeNoCardDim   = Color(hex: "#FF9F0A").opacity(0.18)
	
	// Shimmer
	static let shimmerBase      = Color(hex: "#1C1C1E")
	static let shimmerHighlight = Color(hex: "#3A3A3C")
	
	// Tab bar
	static let tabBarBg         = Color(hex: "#0A0A0A")
	static let tabBarBorder     = Color(hex: "#2C2C2E")
	static let tabIconActive    = Color(hex: "#FFFFFF")
	static let tabTitleActive    = Color(hex: "#F4F4F4")
	static let tabIconInactive  = Color(hex: "#636366")
	
	// Separator
	static let separator        = Color(hex: "#1C1C1E")
}

// MARK: - Typography
enum AppFonts {
	static func monthTitle()         -> Font { .custom("Futura-Medium", size: 32) }
	static func todayPill()          -> Font { .custom("Futura-Medium", size: 14) }
	static func dayName()            -> Font { .custom("Futura-Medium", size: 9) }
	static func dateNumber()         -> Font { .custom("Futura-Bold", size: 14) }
	static func appointmentCount()   -> Font { .custom("Futura-Medium", size: 9) }
	static func timeLabel()          -> Font { .custom("Futura-Medium", size: 18) }
	static func timeSuffix()          -> Font { .custom("Futura-Medium", size: 12) }
	static func timeIndicator()      -> Font { .custom("Futura-Medium", size: 10) }
	static func appointmentName()    -> Font { .custom("Futura-Medium", size: 15) }
	static func appointmentTime()    -> Font { .custom("AvenirNext-Regular", size: 12) }
	static func appointmentService() -> Font { .custom("AvenirNext-Regular", size: 12) }
	static func badge()              -> Font { .custom("Futura-Medium", size: 11) }
	static func barTitle()              -> Font { .custom("Futura-Medium", size: 9) }
	static func stateTitle()         -> Font { .custom("Futura-Medium", size: 24) }
	static func stateSubtitle()      -> Font { .custom("AvenirNext-Regular", size: 15) }
	static func buttonLabel()        -> Font { .custom("Futura-Medium", size: 17) }
	static func tabLabel()           -> Font { .custom("Futura-Medium", size: 10) }
	static func bannerLabel()           -> Font { .custom("Futura-Medium", size: 12) }
	static func nothingBooked()      -> Font { .custom("AvenirNext-Regular", size: 14) }
	static func errorTitle()         -> Font { .custom("Futura-Medium", size: 24) }
	static func errorSubtitle()      -> Font { .custom("AvenirNext-Regular", size: 15) }
}

// MARK: - Spacing & Layout
enum AppLayout {
	static let hPadding: CGFloat         = 16
	static let cardCornerRadius: CGFloat = 14
	static let cardPadding: CGFloat      = 10
	static let cardGap: CGFloat          = 4
	static let hourHeight: CGFloat       = 100
	static let timeColumnWidth: CGFloat  = 24
	static let timeSuffixColumnWidth: CGFloat = 20
	static let dayStripHeight: CGFloat   = 68
	static let tabBarHeight: CGFloat     = 83
	static let headerTopPadding: CGFloat = 16
	static let headerBottomPadding: CGFloat = 14
	static let dayStripTopPadding: CGFloat = 12
	static let contentTopPadding: CGFloat = 20
	static let gridStartHour: Int        = 8   // 8am
	static let gridEndHour: Int          = 21  // 9pm
}

// MARK: - Color hex init
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let r, g, b, a: UInt64
        switch hex.count {
        case 6:
            (r, g, b, a) = ((int >> 16) & 0xFF, (int >> 8) & 0xFF, int & 0xFF, 255)
        case 8:
            (r, g, b, a) = ((int >> 24) & 0xFF, (int >> 16) & 0xFF, (int >> 8) & 0xFF, int & 0xFF)
        default:
            (r, g, b, a) = (0, 0, 0, 255)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
