import SwiftUI

struct TicketPurchaseView: View {
    let event: AppEvent
    let tier: TicketTier
    @EnvironmentObject var appState: AppState
    @Environment(\.dismiss) var dismiss

    @State private var quantity = 1
    @State private var step: PurchaseStep = .summary
    @State private var isProcessing = false

    enum PurchaseStep {
        case summary, payment, confirmation
    }

    var total: Int { tier.priceInPence * quantity }
    var totalFormatted: String {
        total == 0 ? "Free" : "£\(String(format: "%.2f", Double(total) / 100))"
    }

    var body: some View {
        NavigationView {
            ZStack {
                Color.appBackground.ignoresSafeArea()

                switch step {
                case .summary:
                    summaryView
                case .payment:
                    paymentView
                case .confirmation:
                    confirmationView
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    if step == .summary {
                        Button("Cancel") { dismiss() }
                            .foregroundColor(.brand)
                    }
                }
                ToolbarItem(placement: .principal) {
                    Text(step == .confirmation ? "Confirmed" : "Checkout")
                        .font(.titleMedium)
                        .foregroundColor(.white)
                }
            }
        }
        .preferredColorScheme(.dark)
    }

    var summaryView: some View {
        VStack(spacing: 0) {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    // Event header
                    VStack(alignment: .leading, spacing: 8) {
                        Text(event.name)
                            .font(.titleLarge)
                            .foregroundColor(.white)
                        let f = DateFormatter()
                        let _ = { f.dateFormat = "EEE d MMM · h:mm a" }()
                        Text(f.string(from: event.date))
                            .font(.bodyMedium)
                            .foregroundColor(.textSecondary)
                        Text(event.venue)
                            .font(.bodyMedium)
                            .foregroundColor(.textSecondary)
                    }
                    .padding(16)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.surface)
                    .cornerRadius(14)

                    // Tier + quantity
                    VStack(spacing: 0) {
                        HStack {
                            Text(tier.name)
                                .font(.titleMedium)
                                .foregroundColor(.white)
                            Spacer()
                            Text(tier.priceFormatted)
                                .font(.titleMedium)
                                .foregroundColor(.brand)
                        }
                        .padding(16)

                        Divider().background(Color.divider)

                        HStack {
                            Text("Quantity")
                                .font(.bodyMedium)
                                .foregroundColor(.textSecondary)
                            Spacer()
                            HStack(spacing: 16) {
                                Button(action: { if quantity > 1 { quantity -= 1 } }) {
                                    Image(systemName: "minus.circle.fill")
                                        .font(.title2)
                                        .foregroundColor(quantity > 1 ? .brand : .textSecondary)
                                }
                                Text("\(quantity)")
                                    .font(.titleMedium)
                                    .foregroundColor(.white)
                                    .frame(width: 24)
                                Button(action: { if quantity < min(4, tier.available) { quantity += 1 } }) {
                                    Image(systemName: "plus.circle.fill")
                                        .font(.title2)
                                        .foregroundColor(quantity < min(4, tier.available) ? .brand : .textSecondary)
                                }
                            }
                        }
                        .padding(16)
                    }
                    .background(Color.surface)
                    .cornerRadius(14)

                    // Total
                    HStack {
                        Text("Total")
                            .font(.titleMedium)
                            .foregroundColor(.white)
                        Spacer()
                        Text(totalFormatted)
                            .font(.displayMedium)
                            .foregroundColor(.brand)
                    }
                    .padding(16)
                    .background(Color.surface)
                    .cornerRadius(14)
                }
                .padding(20)
            }

            // Continue button
            Button(action: { step = .payment }) {
                Text("Continue to Payment")
                    .font(.titleMedium)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 54)
                    .background(Color.brand)
                    .cornerRadius(14)
            }
            .padding(20)
        }
    }

    var paymentView: some View {
        VStack(spacing: 0) {
            ScrollView {
                VStack(spacing: 20) {
                    // Order recap
                    HStack {
                        Text("\(quantity)x \(tier.name) — \(event.name)")
                            .font(.bodyMedium)
                            .foregroundColor(.textSecondary)
                        Spacer()
                        Text(totalFormatted)
                            .font(.titleMedium)
                            .foregroundColor(.white)
                    }
                    .padding(16)
                    .background(Color.surface)
                    .cornerRadius(12)

                    // Mock payment form
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Card Details")
                            .font(.titleMedium)
                            .foregroundColor(.white)

                        MockCardField(label: "Card number", placeholder: "1234 5678 9012 3456")
                        HStack(spacing: 12) {
                            MockCardField(label: "Expiry", placeholder: "MM / YY")
                            MockCardField(label: "CVC", placeholder: "123")
                        }
                        MockCardField(label: "Name on card", placeholder: "Alex Johnson")
                    }
                    .padding(16)
                    .background(Color.surface)
                    .cornerRadius(14)

                    HStack(spacing: 8) {
                        Image(systemName: "lock.fill")
                        Text("Payments secured by Stripe")
                    }
                    .font(.caption)
                    .foregroundColor(.textSecondary)
                }
                .padding(20)
            }

            VStack(spacing: 12) {
                Button(action: {
                    isProcessing = true
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                        appState.purchaseTickets(event: event, tier: tier, quantity: quantity)
                        isProcessing = false
                        step = .confirmation
                    }
                }) {
                    ZStack {
                        if isProcessing {
                            ProgressView().tint(.white)
                        } else {
                            Text("Pay \(totalFormatted)")
                                .font(.titleMedium)
                                .foregroundColor(.white)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 54)
                    .background(Color.brand)
                    .cornerRadius(14)
                }

                Button(action: { step = .summary }) {
                    Text("Back")
                        .font(.bodyMedium)
                        .foregroundColor(.textSecondary)
                }
            }
            .padding(20)
        }
    }

    var confirmationView: some View {
        VStack(spacing: 32) {
            Spacer()

            VStack(spacing: 20) {
                ZStack {
                    Circle()
                        .fill(Color.brand.opacity(0.2))
                        .frame(width: 100, height: 100)
                    Image(systemName: "checkmark")
                        .font(.system(size: 44, weight: .bold))
                        .foregroundColor(.brand)
                }

                VStack(spacing: 8) {
                    Text("You're going!")
                        .font(.displayMedium)
                        .foregroundColor(.white)
                    Text("\(quantity)x \(tier.name) ticket\(quantity > 1 ? "s" : "") confirmed for")
                        .font(.bodyLarge)
                        .foregroundColor(.textSecondary)
                    Text(event.name)
                        .font(.titleLarge)
                        .foregroundColor(.brand)
                }
            }

            // Add to wallet button (mock)
            Button(action: {}) {
                HStack(spacing: 10) {
                    Image(systemName: "wallet.pass.fill")
                    Text("Add to Apple Wallet")
                }
                .font(.titleMedium)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 54)
                .background(Color(hex: "#1a1a1a"))
                .cornerRadius(14)
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(Color.white.opacity(0.2), lineWidth: 1)
                )
            }
            .padding(.horizontal, 20)

            Button(action: { dismiss() }) {
                Text("View My Tickets")
                    .font(.titleMedium)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 54)
                    .background(Color.brand)
                    .cornerRadius(14)
            }
            .padding(.horizontal, 20)

            Spacer()
        }
    }
}

struct MockCardField: View {
    let label: String
    let placeholder: String
    @State private var text = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(label)
                .font(.label)
                .foregroundColor(.textSecondary)
            TextField(placeholder, text: $text)
                .font(.bodyLarge)
                .foregroundColor(.white)
                .padding(.horizontal, 14)
                .frame(height: 48)
                .background(Color.surfaceElevated)
                .cornerRadius(10)
                .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.divider, lineWidth: 1))
        }
    }
}

#Preview {
    TicketPurchaseView(event: MockData.events[0], tier: MockData.events[0].tiers[1])
        .environmentObject(AppState())
}
