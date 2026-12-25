import SwiftUI

struct SpendListView: View {
    @State private var store = TransactionStore()
    @State private var showAdd = false

    var body: some View {
        NavigationStack {
            List {
                Section {
                    HStack {
                        Text("Всего потрачено").font(.subheadline)
                        Spacer()
                        Text(String(format: "%.2f ₽", store.total)).bold()
                    }
                }

                Section("Траты") {
                    if store.transactions.isEmpty {
                        Text("Пока нет трат").foregroundStyle(.secondary)
                    } else {
                        ForEach(store.transactions) { tx in
                            HStack(spacing: 12) {
                                Image(systemName: tx.category.icon)
                                    .foregroundStyle(.blue)
                                    .frame(width: 24)
                                VStack(alignment: .leading) {
                                    Text(tx.title).font(.headline)
                                    Text("\(tx.category.rawValue) · \(tx.dateText)")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                                Spacer()
                                Text(tx.amountText).bold()
                            }
                        }
                        .onDelete { indexSet in
                            indexSet.forEach { store.delete(store.transactions[$0]) }
                        }
                    }
                }
            }
            .navigationTitle("SpendLog")
            .toolbar {
                Button {
                    showAdd = true
                } label: {
                    Image(systemName: "plus")
                }
            }
            .sheet(isPresented: $showAdd) {
                AddTransactionView(store: store)
            }
        }
    }
}
