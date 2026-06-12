import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var appState: AppState
    @State private var showEditProfile = false
    @State private var showLogoutConfirm = false

    var user: AppUser? { appState.currentUser }

    var totalSpend: String {
        let total = appState.myOrders.filter { $0.status == .completed }
            .reduce(0) { $0 + $1.totalAmountInPence }
        return "£\(String(format: "%.2f", Double(total) / 100))"
    }

    var body: some View {
        NavigationView {
            ZStack {
                Color.appBackground.ignoresSafeArea()

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 0) {
                        // Avatar + name
                        VStack(spacing: 12) {
                            ZStack {
                                Circle()
                                    .fill(Color.brand.opacity(0.2))
                                    .frame(width: 90, height: 90)
                                Text((user?.firstName.prefix(1) ?? "?").uppercased())
                                    .font(.system(size: 40, weight: .bold))
                                    .foregroundColor(.brand)
                            }
                            .padding(.top, 8)

                            VStack(spacing: 4) {
                                Text("\(user?.firstName ?? "") \(user?.lastName ?? "")")
                                    .font(.titleLarge)
                                    .foregroundColor(.white)
                                Text(user?.email ?? "")
                                    .font(.bodyMedium)
                                    .foregroundColor(.textSecondary)
                            }
                        }
                        .padding(.bottom, 28)

                        // Stats row
                        HStack(spacing: 0) {
                            StatCell(label: "Tickets", value: "\(appState.myTickets.count)")
                            Divider().background(Color.divider)
                            StatCell(label: "Orders", value: "\(appState.myOrders.count)")
                            Divider().background(Color.divider)
                            StatCell(label: "Spent", value: totalSpend)
                        }
                        .background(Color.surface)
                        .cornerRadius(14)
                        .padding(.horizontal, 20)
                        .padding(.bottom, 28)

                        // Settings sections
                        VStack(spacing: 20) {
                            SettingsSection(title: "Account") {
                                SettingsRow(icon: "person", label: "Edit Profile") {
                                    showEditProfile = true
                                }
                                SettingsRow(icon: "lock", label: "Change Password") {}
                                SettingsRow(icon: "bell", label: "Notification Preferences") {}
                            }

                            SettingsSection(title: "Orders") {
                                SettingsRow(icon: "bag", label: "Order History") {}
                                SettingsRow(icon: "questionmark.circle", label: "Help & Support") {}
                            }

                            SettingsSection(title: "") {
                                SettingsRow(icon: "rectangle.portrait.and.arrow.right", label: "Log Out", textColor: .red) {
                                    showLogoutConfirm = true
                                }
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.bottom, 40)
                    }
                }
            }
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.large)
            .alert("Log Out", isPresented: $showLogoutConfirm) {
                Button("Log Out", role: .destructive) { appState.logout() }
                Button("Cancel", role: .cancel) {}
            } message: {
                Text("Are you sure you want to log out?")
            }
            .sheet(isPresented: $showEditProfile) {
                EditProfileView()
            }
        }
    }
}

struct StatCell: View {
    let label: String
    let value: String

    var body: some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.titleLarge)
                .foregroundColor(.white)
            Text(label)
                .font(.caption)
                .foregroundColor(.textSecondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 16)
    }
}

struct SettingsSection<Content: View>: View {
    let title: String
    @ViewBuilder var content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            if !title.isEmpty {
                Text(title.uppercased())
                    .font(.system(size: 12, weight: .medium))
                    .tracking(1)
                    .foregroundColor(.textSecondary)
                    .padding(.horizontal, 16)
                    .padding(.bottom, 8)
            }

            VStack(spacing: 0) {
                content
            }
            .background(Color.surface)
            .cornerRadius(14)
        }
    }
}

struct SettingsRow: View {
    let icon: String
    let label: String
    var textColor: Color = .white
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 14) {
                Image(systemName: icon)
                    .font(.system(size: 16))
                    .foregroundColor(.brand)
                    .frame(width: 28)
                Text(label)
                    .font(.bodyLarge)
                    .foregroundColor(textColor)
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.caption)
                    .foregroundColor(.textSecondary)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 15)
        }
        .background(Color.surface)
        Divider()
            .background(Color.divider)
            .padding(.leading, 58)
    }
}

struct EditProfileView: View {
    @EnvironmentObject var appState: AppState
    @Environment(\.dismiss) var dismiss
    @State private var firstName: String = ""
    @State private var lastName: String = ""
    @State private var phone: String = ""

    var body: some View {
        NavigationView {
            ZStack {
                Color.appBackground.ignoresSafeArea()
                VStack(spacing: 16) {
                    MansionTextField(title: "First name", text: $firstName)
                    MansionTextField(title: "Last name", text: $lastName)
                    MansionTextField(title: "Phone", text: $phone, keyboardType: .phonePad)
                    Spacer()
                }
                .padding(20)
            }
            .navigationTitle("Edit Profile")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") { dismiss() }.foregroundColor(.brand)
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") { dismiss() }.foregroundColor(.brand)
                }
            }
            .onAppear {
                firstName = appState.currentUser?.firstName ?? ""
                lastName = appState.currentUser?.lastName ?? ""
                phone = appState.currentUser?.phone ?? ""
            }
        }
        .preferredColorScheme(.dark)
    }
}

#Preview {
    ProfileView().environmentObject(AppState())
}
