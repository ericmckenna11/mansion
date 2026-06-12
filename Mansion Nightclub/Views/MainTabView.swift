import SwiftUI

struct MainTabView: View {
    @EnvironmentObject var appState: AppState
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(0)

            TicketsView()
                .tabItem {
                    Label("Events", systemImage: "calendar.badge.clock")
                }
                .tag(1)

            NotificationsView()
                .tabItem {
                    Label("Notifications", systemImage: selectedTab == 2 ? "bell.fill" : "bell")
                }
                .badge(appState.unreadNotificationCount)
                .tag(2)

            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person.fill")
                }
                .tag(3)
        }
        .tint(Color.brand)
        .preferredColorScheme(.dark)
    }
}

#Preview {
    MainTabView().environmentObject(AppState())
}
