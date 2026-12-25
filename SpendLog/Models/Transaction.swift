import Foundation

enum TransactionCategory: String, Codable, CaseIterable, Identifiable {
    case food = "Еда"
    case transport = "Транспорт"
    case entertainment = "Развлечения"
    case housing = "Жильё"
    case other = "Другое"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .food: return "fork.knife"
        case .transport: return "car"
        case .entertainment: return "gamecontroller"
        case .housing: return "house"
        case .other: return "ellipsis.circle"
        }
    }
}

struct Transaction: Codable, Identifiable {
    let id: UUID
    let title: String
    let amount: Double
    let category: TransactionCategory
    let date: Date

    var amountText: String {
        String(format: "%.2f ₽", amount)
    }

    var dateText: String {
        let df = DateFormatter()
        df.dateStyle = .medium
        return df.string(from: date)
    }
}
