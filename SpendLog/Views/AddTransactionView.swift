import SwiftUI

struct AddTransactionView: View {
    let store: TransactionStore
    @Environment(\.dismiss) private var dismiss

    @State private var title = ""
    @State private var amount = ""
    @State private var category: TransactionCategory = .food

    private var isValid: Bool {
        !title.trimmingCharacters(in: .whitespaces).isEmpty &&
        (Double(amount) ?? 0) > 0
    }

    var body: some View {
        NavigationStack {
            Form {
                TextField("Название", text: $title)
                TextField("Сумма", text: $amount)
                    .keyboardType(.decimalPad)
                Picker("Категория", selection: $category) {
                    ForEach(TransactionCategory.allCases) { cat in
                        Label(cat.rawValue, systemImage: cat.icon).tag(cat)
                    }
                }
            }
            .navigationTitle("Новая трата")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Отмена") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Сохранить") {
                        guard let value = Double(amount), value > 0 else { return }
                        let tx = Transaction(
                            id: UUID(),
                            title: title.trimmingCharacters(in: .whitespaces),
                            amount: value,
                            category: category,
                            date: Date()
                        )
                        store.add(tx)
                        dismiss()
                    }
                    .disabled(!isValid)
                }
            }
        }
    }
}
