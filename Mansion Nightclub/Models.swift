import Foundation

enum EventStatus: String, Codable {
    case draft = "DRAFT"
    case published = "PUBLISHED"
    case cancelled = "CANCELLED"
    case completed = "COMPLETED"
}

enum TicketStatus: String, Codable {
    case valid = "VALID"
    case used = "USED"
    case cancelled = "CANCELLED"
    case refunded = "REFUNDED"
}

enum OrderStatus: String, Codable {
    case pending = "PENDING"
    case completed = "COMPLETED"
    case refunded = "REFUNDED"
    case cancelled = "CANCELLED"
}

struct AppEvent: Identifiable {
    let id: String
    let name: String
    let description: String
    let date: Date
    let doorsOpen: Date
    let venue: String
    let artworkGradient: [String]  // gradient colours for mock artwork
    let capacity: Int
    let status: EventStatus
    var tiers: [TicketTier]

    var ticketsSold: Int { tiers.reduce(0) { $0 + $1.sold } }
    var availabilityPercent: Double { Double(ticketsSold) / Double(capacity) }
    var isSoldOut: Bool { tiers.allSatisfy { $0.available == 0 } }
}

struct TicketTier: Identifiable {
    let id: String
    let eventId: String
    let name: String
    let priceInPence: Int
    let quantity: Int
    var sold: Int
    let saleStartsAt: Date?
    let saleEndsAt: Date?
    let isVisible: Bool

    var available: Int { max(0, quantity - sold) }
    var isSoldOut: Bool { available == 0 }
    var priceFormatted: String {
        priceInPence == 0 ? "Free" : "£\(String(format: "%.2f", Double(priceInPence) / 100))"
    }
}

struct Order: Identifiable {
    let id: String
    let event: AppEvent
    let tickets: [Ticket]
    let totalAmountInPence: Int
    let status: OrderStatus
    let createdAt: Date

    var totalFormatted: String {
        "£\(String(format: "%.2f", Double(totalAmountInPence) / 100))"
    }
}

struct Ticket: Identifiable {
    let id: String
    let orderId: String
    let tier: TicketTier
    let event: AppEvent
    let qrCode: String
    var status: TicketStatus
    let createdAt: Date
    var scannedAt: Date?
}

struct AppNotification: Identifiable {
    let id: String
    let title: String
    let body: String
    let eventId: String?
    let sentAt: Date
    var isRead: Bool
}

struct AppUser {
    let id: String
    var firstName: String
    var lastName: String
    var email: String
    var phone: String
}
