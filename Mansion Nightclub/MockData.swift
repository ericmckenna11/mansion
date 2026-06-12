import Foundation

struct MockData {

    static let user = AppUser(
        id: "user-1",
        firstName: "Alex",
        lastName: "Johnson",
        email: "alex@example.com",
        phone: "+44 7700 900123"
    )

    static let events: [AppEvent] = [
        AppEvent(
            id: "event-1",
            name: "RAVE AT MANSION",
            description: "Liverpool's biggest underground rave returns to Mansion. Three rooms, eight hours, zero compromise. Featuring residents B2B alongside special guests from Berlin's finest clubs.",
            date: Calendar.current.date(byAdding: .day, value: 5, to: Date())!,
            doorsOpen: Calendar.current.date(byAdding: .hour, value: -1, to: Calendar.current.date(byAdding: .day, value: 5, to: Date())!)!,
            venue: "Mansion Nightclub, Liverpool",
            artworkGradient: ["#1a1208", "#4a3510"],
            capacity: 500,
            status: .published,
            tiers: [
                TicketTier(id: "tier-1a", eventId: "event-1", name: "Early Bird", priceInPence: 1000, quantity: 100, sold: 100, saleStartsAt: nil, saleEndsAt: nil, isVisible: true),
                TicketTier(id: "tier-1b", eventId: "event-1", name: "Standard", priceInPence: 1500, quantity: 250, sold: 180, saleStartsAt: nil, saleEndsAt: nil, isVisible: true),
                TicketTier(id: "tier-1c", eventId: "event-1", name: "VIP", priceInPence: 3500, quantity: 50, sold: 12, saleStartsAt: nil, saleEndsAt: nil, isVisible: true),
                TicketTier(id: "tier-1d", eventId: "event-1", name: "Guestlist", priceInPence: 0, quantity: 100, sold: 45, saleStartsAt: nil, saleEndsAt: nil, isVisible: true)
            ]
        ),
        AppEvent(
            id: "event-2",
            name: "TECHNO FRIDAY",
            description: "Pure techno. No exceptions. Our Friday night residency brings you the hardest hitting techno from local and international selectors.",
            date: Calendar.current.date(byAdding: .day, value: 12, to: Date())!,
            doorsOpen: Calendar.current.date(byAdding: .hour, value: -1, to: Calendar.current.date(byAdding: .day, value: 12, to: Date())!)!,
            venue: "Mansion Nightclub, Liverpool",
            artworkGradient: ["#0d0d0d", "#2a1f0a"],
            capacity: 400,
            status: .published,
            tiers: [
                TicketTier(id: "tier-2a", eventId: "event-2", name: "Early Bird", priceInPence: 800, quantity: 80, sold: 55, saleStartsAt: nil, saleEndsAt: nil, isVisible: true),
                TicketTier(id: "tier-2b", eventId: "event-2", name: "Standard", priceInPence: 1200, quantity: 220, sold: 90, saleStartsAt: nil, saleEndsAt: nil, isVisible: true),
                TicketTier(id: "tier-2c", eventId: "event-2", name: "VIP", priceInPence: 2500, quantity: 40, sold: 8, saleStartsAt: nil, saleEndsAt: nil, isVisible: true)
            ]
        ),
        AppEvent(
            id: "event-3",
            name: "BANK HOLIDAY SPECIAL",
            description: "Extended bank holiday weekend special. 12 hours of music across two floors with a carefully curated lineup celebrating the best of house and techno.",
            date: Calendar.current.date(byAdding: .day, value: 19, to: Date())!,
            doorsOpen: Calendar.current.date(byAdding: .hour, value: -1, to: Calendar.current.date(byAdding: .day, value: 19, to: Date())!)!,
            venue: "Mansion Nightclub, Liverpool",
            artworkGradient: ["#141008", "#3d2e0e"],
            capacity: 600,
            status: .published,
            tiers: [
                TicketTier(id: "tier-3a", eventId: "event-3", name: "Early Bird", priceInPence: 1200, quantity: 120, sold: 40, saleStartsAt: nil, saleEndsAt: nil, isVisible: true),
                TicketTier(id: "tier-3b", eventId: "event-3", name: "Standard", priceInPence: 1800, quantity: 300, sold: 20, saleStartsAt: nil, saleEndsAt: nil, isVisible: true),
                TicketTier(id: "tier-3c", eventId: "event-3", name: "VIP", priceInPence: 5000, quantity: 60, sold: 5, saleStartsAt: nil, saleEndsAt: nil, isVisible: true)
            ]
        )
    ]

    static let myTickets: [Ticket] = [
        Ticket(
            id: "ticket-1",
            orderId: "order-1",
            tier: TicketTier(id: "tier-1b", eventId: "event-1", name: "Standard", priceInPence: 1500, quantity: 250, sold: 180, saleStartsAt: nil, saleEndsAt: nil, isVisible: true),
            event: events[0],
            qrCode: "MNS-2026-TICKET-A7F3B2C1",
            status: .valid,
            createdAt: Calendar.current.date(byAdding: .day, value: -2, to: Date())!
        ),
        Ticket(
            id: "ticket-2",
            orderId: "order-1",
            tier: TicketTier(id: "tier-1b", eventId: "event-1", name: "Standard", priceInPence: 1500, quantity: 250, sold: 180, saleStartsAt: nil, saleEndsAt: nil, isVisible: true),
            event: events[0],
            qrCode: "MNS-2026-TICKET-D4E5F6G7",
            status: .valid,
            createdAt: Calendar.current.date(byAdding: .day, value: -2, to: Date())!
        )
    ]

    static let myOrders: [Order] = [
        Order(
            id: "order-1",
            event: events[0],
            tickets: myTickets,
            totalAmountInPence: 3000,
            status: .completed,
            createdAt: Calendar.current.date(byAdding: .day, value: -2, to: Date())!
        )
    ]

    static let notifications: [AppNotification] = [
        AppNotification(id: "notif-1", title: "Tickets Confirmed!", body: "Your 2x Standard tickets for RAVE AT MANSION have been confirmed and added to your Wallet.", eventId: "event-1", sentAt: Calendar.current.date(byAdding: .day, value: -2, to: Date())!, isRead: false),
        AppNotification(id: "notif-2", title: "Don't miss tomorrow night", body: "Doors open at 10PM for RAVE AT MANSION. Show your QR code at entry. See you on the floor.", eventId: "event-1", sentAt: Calendar.current.date(byAdding: .day, value: -1, to: Date())!, isRead: false),
        AppNotification(id: "notif-3", title: "Bank Holiday Special tickets on sale", body: "Early Bird tickets for the Bank Holiday Special are now live. Limited quantities available.", eventId: "event-3", sentAt: Calendar.current.date(byAdding: .day, value: -3, to: Date())!, isRead: true)
    ]
}
