import SwiftUI

struct RegisterView: View {
    @EnvironmentObject var appState: AppState
    @Environment(\.dismiss) var dismiss
    @State private var firstName = ""
    @State private var lastName = ""
    @State private var email = ""
    @State private var phone = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var isLoading = false

    var isValid: Bool {
        !firstName.isEmpty && !lastName.isEmpty && !email.isEmpty &&
        !password.isEmpty && password == confirmPassword && password.count >= 6
    }

    var body: some View {
        NavigationView {
            ZStack {
                Color.appBackground.ignoresSafeArea()
                ScrollView {
                    VStack(spacing: 0) {
                        Text("Create Account")
                            .font(.displayMedium)
                            .foregroundColor(.white)
                            .padding(.top, 8)
                            .padding(.bottom, 32)

                        VStack(spacing: 16) {
                            HStack(spacing: 12) {
                                MansionTextField(title: "First name", text: $firstName)
                                MansionTextField(title: "Last name", text: $lastName)
                            }
                            MansionTextField(title: "Email", text: $email, keyboardType: .emailAddress)
                            MansionTextField(title: "Phone", text: $phone, keyboardType: .phonePad)
                            MansionTextField(title: "Password", text: $password, isSecure: true)
                            MansionTextField(title: "Confirm password", text: $confirmPassword, isSecure: true)
                        }
                        .padding(.horizontal, 24)

                        if !password.isEmpty && !confirmPassword.isEmpty && password != confirmPassword {
                            Text("Passwords do not match")
                                .font(.caption)
                                .foregroundColor(.red)
                                .padding(.top, 8)
                        }

                        Button(action: {
                            isLoading = true
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                                isLoading = false
                                appState.register(firstName: firstName, lastName: lastName, email: email, password: password, phone: phone)
                                dismiss()
                            }
                        }) {
                            ZStack {
                                if isLoading {
                                    ProgressView().tint(.white)
                                } else {
                                    Text("Create Account")
                                        .font(.titleMedium)
                                        .foregroundColor(.white)
                                }
                            }
                            .frame(maxWidth: .infinity)
                            .frame(height: 54)
                            .background(isValid ? Color.brand : Color.brand.opacity(0.4))
                            .cornerRadius(14)
                        }
                        .disabled(!isValid)
                        .padding(.horizontal, 24)
                        .padding(.top, 32)
                        .padding(.bottom, 40)
                    }
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") { dismiss() }
                        .foregroundColor(.brand)
                }
            }
        }
        .preferredColorScheme(.dark)
    }
}

#Preview {
    RegisterView().environmentObject(AppState())
}
