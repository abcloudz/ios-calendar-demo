import SwiftUI

struct BottomTabBarView: View {
	@Binding var activeTab: TabItem
	
	var body: some View {
		VStack(spacing: 0) {
			HStack(spacing: 8) {
				HStack {
					Spacer()
						.frame(width: 2)
					
					ForEach(TabItem.allCases, id: \.self) { tab in
						TabBarItem(tab: tab, isActive: activeTab == tab)
							.frame(maxWidth: .infinity)
							.onTapGesture {
								withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
									activeTab = tab
								}
							}
					}
					
					Spacer()
						.frame(width: 2)
				}
				.frame(height: 56)
				.background(AppColors.surfacePill, in: Capsule())
				
				// Profile photo placeholder
				ProfileTabItem()
					.frame(width: 56, height: 56)
					.background(AppColors.surfacePill, in: Capsule())
			}
			.padding(.top, 19)
			.padding(.bottom, 19) // safe area padding
		}
	}
}

// MARK: - TabBarItem
private struct TabBarItem: View {
	let tab: TabItem
	let isActive: Bool
	
	var body: some View {
		HStack {
			Spacer()
			
			VStack() {
				Spacer()
					.frame(height: 7.0)
				
				if let icon = tab.icon {
					Image(icon)
						.font(.system(size: 22, weight: isActive ? .semibold : .regular))
						.foregroundStyle(AppColors.tabTitleActive)
						.frame(width: 20, height: 20)
				}
				
				Spacer()
					.frame(height: 4.0)
				
				Text(tab.label)
					.font(AppFonts.tabLabel())
					.foregroundStyle(AppColors.tabTitleActive)
				
				Spacer()
					.frame(height: 7.0)
			}
			
			Spacer()
		}
		.frame(height: 48)
		.background {
			if isActive {
				RoundedRectangle(cornerRadius: 50)
					.fill(.ultraThinMaterial)
					.transition(.scale(scale: 0.8).combined(with: .opacity))
			}
		}
		.animation(.spring(response: 0.3, dampingFraction: 0.7), value: isActive)
	}
}

// MARK: - ProfileTabItem
private struct ProfileTabItem: View {
	var body: some View {
		Circle()
			.fill(AppColors.surfaceSecondary)
			.frame(width: 48, height: 48)
			.overlay(
				Image(systemName: "person.fill")
					.font(.system(size: 24))
					.foregroundStyle(AppColors.textSecondary)
			)
	}
}

#Preview {
	BottomTabBarView(activeTab: .constant(.calendar))
		.background(AppColors.tabBarBg)
		.preferredColorScheme(.dark)
}
