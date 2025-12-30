//
//  ExpensesViewModel.swift
//  FinanceGaze
//

import SwiftUI
import Combine

class ExpensesViewModel: ObservableObject {
    @Published var expenses: [Expense] = []
    @Published var selectedCategory: ExpenseCategory?
    @Published var showingAddExpense = false
    @Published var searchText = ""
    
    private var dataService = DataSyncService.shared
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        setupSubscriptions()
    }
    
    private func setupSubscriptions() {
        dataService.$expenses
            .sink { [weak self] expenses in
                self?.expenses = expenses.sorted { $0.date > $1.date }
            }
            .store(in: &cancellables)
    }
    
    var filteredExpenses: [Expense] {
        var result = expenses
        
        if let category = selectedCategory {
            result = result.filter { $0.category == category }
        }
        
        if !searchText.isEmpty {
            result = result.filter { 
                $0.notes.localizedCaseInsensitiveContains(searchText) ||
                $0.category.rawValue.localizedCaseInsensitiveContains(searchText)
            }
        }
        
        return result
    }
    
    var categoryTotals: [(ExpenseCategory, Double)] {
        HelperFunctions.generateExpenseChartData(expenses: expenses)
    }
    
    var totalAmount: Double {
        expenses.reduce(0) { $0 + $1.amount }
    }
    
    func addExpense(amount: Double, category: ExpenseCategory, notes: String, isRecurring: Bool) {
        let expense = Expense(
            amount: amount,
            category: category,
            notes: notes,
            isRecurring: isRecurring
        )
        dataService.addExpense(expense)
        showingAddExpense = false
    }
    
    func deleteExpense(_ expense: Expense) {
        dataService.deleteExpense(expense)
    }
    
    func deleteExpenses(at offsets: IndexSet) {
        offsets.forEach { index in
            let expense = filteredExpenses[index]
            deleteExpense(expense)
        }
    }
}

