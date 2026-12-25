import Foundation
import Observation

@MainActor
@Observable
final class TransactionStore {
    var transactions: [Transaction] = []
    private let key = "transactions_v1"

    init() {
        load()
    }

    func add(_ tx: Transaction) {
        transactions.insert(tx, at: 0)
        save()
    }

    func delete(_ tx: Transaction) {
        transactions.removeAll { $0.id == tx.id }
        save()
    }

    var total: Double {
        transactions.reduce(0) { $0 + $1.amount }
    }

    func total(for category: TransactionCategory) -> Double {
        transactions.filter { $0.category == category }.reduce(0) { $0 + $1.amount }
    }

    private func load() {
        guard let data = UserDefaults.standard.data(forKey: key),
              let decoded = try? JSONDecoder().decode([Transaction].self, from: data) else {
            return
        }
        transactions = decoded
    }

    private func save() {
        if let data = try? JSONEncoder().encode(transactions) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
}
