import SwiftUI

struct TicketsView: View {
    @EnvironmentObject var appState: AppState
    @State private var selectedTicket: Ticket? = nil

    var activeTickets: [Ticket] {
        appState.myTickets.filter { $0.status == .valid }
    }

    var pastTickets: [Ticket] {
        appState.myTickets.filter { $0.status != .valid }
    }

    var body: some View {
        NavigationView {
            ZStack {
                Color.appBackground.ignoresSafeArea()

                if appState.myTickets.isEmpty {
                    emptyState
                } else {
                    ScrollView(showsIndicators: false) {
                        VStack(alignment: .leading, spacing: 0) {
                            if !activeTickets.isEmpty {
                                sectionHeader("Upcoming")
                                VStack(spacing: 12) {
                                    ForEach(activeTickets) { ticket in
                                        TicketCardView(ticket: ticket)
                                            .onTapGesture { selectedTicket = ticket }
                                    }
                                }
                                .padding(.horizontal, 20)
                                .padding(.bottom, 28)
                            }

                            if !pastTickets.isEmpty {
                                sectionHeader("Past")
                                VStack(spacing: 12) {
                                    ForEach(pastTickets) { ticket in
                                        TicketCardView(ticket: ticket, isPast: true)
                                            .onTapGesture { selectedTicket = ticket }
                                    }
                                }
                                .padding(.horizontal, 20)
                                .padding(.bottom, 28)
                            }
                        }
                        .padding(.top, 8)
                    }
                }
            }
            .navigationTitle("My Tickets")
            .navigationBarTitleDisplayMode(.large)
            .sheet(item: $selectedTicket) { ticket in
                TicketDetailView(ticket: ticket)
            }
        }
    }

    func sectionHeader(_ title: String) -> some View {
        Text(title)
            .font(.titleMedium)
            .foregroundColor(.textSecondary)
            .padding(.horizontal, 20)
            .padding(.bottom, 12)
    }

    var emptyState: some View {
        VStack(spacing: 16) {
            Image(systemName: "ticket")
                .font(.system(size: 56))
                .foregroundColor(.textSecondary)
            Text("No tickets yet")
                .font(.titleLarge)
                .foregroundColor(.white)
            Text("Browse upcoming events and get your tickets")
                .font(.bodyMedium)
                .foregroundColor(.textSecondary)
                .multilineTextAlignment(.center)
        }
        .padding(40)
    }
}

struct TicketCardView: View {
    let ticket: Ticket
    var isPast: Bool = false

    private var dateString: String {
        let f = DateFormatter()
        f.dateFormat = "EEE d MMM"
        return f.string(from: ticket.event.date).uppercased()
    }

    var body: some View {
        HStack(spacing: 0) {
            // Left colour strip
            Rectangle()
                .fill(isPast ? Color.textSecondary : Color.brand)
                .frame(width: 4)

            HStack(spacing: 14) {
                // Event artwork square
                LinearGradient(
                    colors: ticket.event.artworkGradient.map { Color(hex: $0) },
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .frame(width: 60, height: 60)
                .cornerRadius(10)

                VStack(alignment: .leading, spacing: 4) {
                    Text(ticket.event.name)
                        .font(.titleMedium)
                        .foregroundColor(isPast ? .textSecondary : .white)
                    Text(ticket.tier.name)
                        .font(.bodyMedium)
                        .foregroundColor(.textSecondary)
                    Text(dateString)
                        .font(.caption)
                        .foregroundColor(.textSecondary)
                }

                Spacer()

                VStack(alignment: .trailing, spacing: 4) {
                    Image(systemName: "qrcode")
                        .font(.title2)
                        .foregroundColor(isPast ? .textSecondary : .brand)
                    Text(isPast ? "USED" : "VALID")
                        .font(.system(size: 10, weight: .bold))
                        .tracking(1)
                        .foregroundColor(isPast ? .textSecondary : .green)
                }
            }
            .padding(14)
        }
        .background(Color.surface)
        .cornerRadius(14)
        .opacity(isPast ? 0.6 : 1)
    }
}

#Preview {
    TicketsView().environmentObject(AppState())
}
