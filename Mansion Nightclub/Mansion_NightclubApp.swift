import SwiftUI

@main
struct Mansion_NightclubApp: App {
    @StateObject private var appState = AppState()

    init() {
        for family in UIFont.familyNames.sorted() {
            for name in UIFont.fontNames(forFamilyName: family) {
                if name.lowercased().contains("druk") || name.lowercased().contains("mona") {
                    print("✅ Font loaded: \(name)")
                }
            }
        }
    }

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(appState)
        }
    }
}
