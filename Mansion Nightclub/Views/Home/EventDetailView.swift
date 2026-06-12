import SwiftUI

struct EventDetailView: View {
    let event: AppEvent
    @EnvironmentObject var appState: AppState
    @Environment(\.dismiss) var dismiss
    @State private var selectedTier: TicketTier? = nil
    @State private var showPurchase = false

    private var dateString: String {
        let f = DateFormatter()
        f.dateFormat = "EEEE d MMMM yyyy"
        return f.string(from: event.date)
    }

    private var doorsString: String {
        let f = DateFormatter()
        f.dateFormat = "h:mm a"
        return "Doors \(f.string(from: event.doorsOpen))"
    }

    var body: some View {
        ZStack(alignment: .topLeading) {
            Color.appBackground.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 0) {
                    // Artwork header
                    ZStack(alignment: .bottomLeading) {
                        LinearGradient(
                            colors: event.artworkGradient.map { Color(hex: $0) },
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                        .frame(height: 280)

                        LinearGradient(
                            colors: [.clear, Color.appBackground],
                            startPoint: .center,
                            endPoint: .bottom
                        )
                        .frame(height: 280)

                        VStack(alignment: .leading, spacing: 4) {
                            Text(event.name)
                                .font(.displayLarge)
                                .foregroundColor(.white)
                            Text(dateString)
                                .font(.bodyMedium)
                                .foregroundColor(.textSecondary)
                        }
                        .padding(20)
                    }

                    VStack(alignment: .leading, spacing: 24) {
                        // Meta info
                        HStack(spacing: 20) {
                            InfoChip(icon: "calendar", text: dateString)
                            InfoChip(icon: "clock", text: doorsString)
                        }
                        InfoChip(icon: "mappin", text: event.venue)

                        Divider().background(Color.divider)

                        // Description
                        Text(event.description)
                            .font(.bodyLarge)
                            .foregroundColor(.textSecondary)
                            .lineSpacing(6)

                        Divider().background(Color.divider)

                        // Ticket tiers
                        Text("Tickets")
                            .font(.titleLarge)
                            .foregroundColor(.white)

                        VStack(spacing: 12) {
                            ForEach(event.tiers.filter { $0.isVisible }) { tier in
                                TierRowView(tier: tier, isSelected: selectedTier?.id == tier.id) {
                                    if !tier.isSoldOut {
                                        selectedTier = tier
                                    }
                                }
                            }
                        }
                    }
                    .padding(20)

                    Spacer().frame(height: 100)
                }
            }

            // Back button
            Button(action: { dismiss() }) {
                Image(systemName: "chevron.left")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(width: 40, height: 40)
                    .background(Color.black.opacity(0.5))
                    .clipShape(Circle())
            }
            .padding(.top, 52)
            .padding(.leading, 16)

            // CTA
            VStack {
                Spacer()
                Button(action: {
                    if selectedTier != nil { showPurchase = true }
                }) {
                    Text(selectedTier == nil ? "Select a Ticket Type" : "Buy \(selectedTier!.name) — \(selectedTier!.priceFormatted)")
                        .font(.titleMedium)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 54)
                        .background(selectedTier != nil ? Color.brand : Color.surface)
                        .cornerRadius(14)
                }
                .disabled(selectedTier == nil)
                .padding(.horizontal, 20)
                .padding(.bottom, 30)
            }
        }
        .ignoresSafeArea()
        .sheet(isPresented: $showPurchase) {
            if let tier = selectedTier {
                TicketPurchaseView(event: event, tier: tier)
            }
        }
    }
}

struct InfoChip: View {
    let icon: String
    let text: String

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .foregroundColor(.brand)
                .font(.label)
            Text(text)
                .font(.bodyMedium)
                .foregroundColor(.textSecondary)
        }
    }
}

struct TierRowView: View {
    let tier: TicketTier
    let isSelected: Bool
    let onTap: () -> Void

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(tier.name)
                    .font(.titleMedium)
                    .foregroundColor(tier.isSoldOut ? .textSecondary : .white)
                Text(tier.isSoldOut ? "Sold out" : "\(tier.available) remaining")
                    .font(.caption)
                    .foregroundColor(.textSecondary)
            }
            Spacer()
            Text(tier.priceFormatted)
                .font(.titleMedium)
                .foregroundColor(tier.isSoldOut ? .textSecondary : .brand)
        }
        .padding(16)
        .background(isSelected ? Color.brand.opacity(0.15) : Color.surface)
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(isSelected ? Color.brand : Color.divider, lineWidth: isSelected ? 1.5 : 1)
        )
        .opacity(tier.isSoldOut ? 0.5 : 1)
        .onTapGesture(perform: onTap)
    }
}

#Preview {
    EventDetailView(event: MockData.events[0])
        .environmentObject(AppState())
}
