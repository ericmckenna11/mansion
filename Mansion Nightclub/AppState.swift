import SwiftUI
import Combine

class AppState: ObservableObject {
    @Published var isAuthenticated = true
    @Published var currentUser: AppUser? = MockData.user
    @Published var myTickets: [Ticket] = MockData.myTickets
    @Published var myOrders: [Order] = MockData.myOrders
    @Published var notifications: [AppNotification] = MockData.notifications
    @Published var events: [AppEvent] = MockData.events

    var unreadNotificationCount: Int {
        notifications.filter { !$0.isRead }.count
    }

    func login(email: String, password: String) {
        currentUser = MockData.user
        isAuthenticated = true
    }

    func register(firstName: String, lastName: String, email: String, password: String, phone: String) {
        currentUser = AppUser(id: UUID().uuidString, firstName: firstName, lastName: lastName, email: email, phone: phone)
        isAuthenticated = true
    }

    func logout() {
        currentUser = nil
        isAuthenticated = false
    }

    func markNotificationRead(id: String) {
        if let index = notifications.firstIndex(where: { $0.id == id }) {
            notifications[index].isRead = true
        }
    }

    func markAllNotificationsRead() {
        for index in notifications.indices {
            notifications[index].isRead = true
        }
    }

    func purchaseTickets(event: AppEvent, tier: TicketTier, quantity: Int) {
        var newTickets: [Ticket] = []
        for _ in 0..<quantity {
            let ticket = Ticket(
                id: UUID().uuidString,
                orderId: UUID().uuidString,
                tier: tier,
                event: event,
                qrCode: "MNS-\(Int.random(in: 1000...9999))-\(UUID().uuidString.prefix(8).uppercased())",
                status: .valid,
                createdAt: Date()
            )
            newTickets.append(ticket)
        }
        myTickets.append(contentsOf: newTickets)
        let order = Order(
            id: UUID().uuidString,
            event: event,
            tickets: newTickets,
            totalAmountInPence: tier.priceInPence * quantity,
            status: .completed,
            createdAt: Date()
        )
        myOrders.insert(order, at: 0)
    }
}
