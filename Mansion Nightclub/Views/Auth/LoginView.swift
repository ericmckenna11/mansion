import SwiftUI

struct LoginView: View {
    @EnvironmentObject var appState: AppState
    @State private var email = ""
    @State private var password = ""
    @State private var isLoading = false
    @State private var showRegister = false

    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 0) {
                    // Header
                    VStack(spacing: 12) {
                        ZStack {
                            Circle()
                                .fill(Color.brand.opacity(0.15))
                                .frame(width: 80, height: 80)
                            Text("M")
                                .font(.system(size: 36, weight: .bold))
                                .foregroundColor(.brand)
                        }
                        .padding(.top, 60)

                        Text("MANSION")
                            .font(.system(size: 22, weight: .black))
                            .tracking(6)
                            .foregroundColor(.white)

                        Text("Sign in to your account")
                            .font(.bodyMedium)
                            .foregroundColor(.textSecondary)
                    }
                    .padding(.bottom, 48)

                    // Form
                    VStack(spacing: 16) {
                        MansionTextField(title: "Email", text: $email, keyboardType: .emailAddress)
                        MansionTextField(title: "Password", text: $password, isSecure: true)
                    }
                    .padding(.horizontal, 24)

                    Button(action: {
                        isLoading = true
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                            isLoading = false
                            appState.login(email: email, password: password)
                        }
                    }) {
                        ZStack {
                            if isLoading {
                                ProgressView().tint(.white)
                            } else {
                                Text("Sign In")
                                    .font(.titleMedium)
                                    .foregroundColor(.white)
                            }
                        }
                        .frame(maxWidth: .infinity)
                        .frame(height: 54)
                        .background(Color.brand)
                        .cornerRadius(14)
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 28)

                    Button("Forgot password?") {}
                        .font(.bodyMedium)
                        .foregroundColor(.brand)
                        .padding(.top, 16)

                    Spacer().frame(height: 48)

                    HStack {
                        Text("New to Mansion?")
                            .foregroundColor(.textSecondary)
                        Button("Create account") { showRegister = true }
                            .foregroundColor(.brand)
                    }
                    .font(.bodyMedium)
                    .padding(.bottom, 40)
                }
            }
        }
        .sheet(isPresented: $showRegister) {
            RegisterView()
        }
    }
}

#Preview {
    LoginView().environmentObject(AppState())
}
