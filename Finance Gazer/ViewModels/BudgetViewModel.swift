//
//  BudgetViewModel.swift
//  FinanceGaze
//

import SwiftUI
import Combine

class BudgetViewModel: ObservableObject {
    @Published var budgets: [Budget] = []
    @Published var showingAddBudget = false
    @Published var monthlyIncome: Double = 0
    @Published var selectedMonth: Date = Date()
    
    private var dataService = DataSyncService.shared
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        loadMonthlyIncome()
        setupSubscriptions()
    }
    
    private func setupSubscriptions() {
        dataService.$budgets
            .sink { [weak self] budgets in
                self?.updateBudgets(budgets)
            }
            .store(in: &cancellables)
    }
    
    private func updateBudgets(_ allBudgets: [Budget]) {
        let startOfMonth = selectedMonth.startOfMonth
        budgets = allBudgets.filter { $0.month.startOfMonth == startOfMonth }
    }
    
    private func loadMonthlyIncome() {
        monthlyIncome = UserDefaults.standard.double(forKey: "monthlyIncome")
    }
    
    func saveMonthlyIncome() {
        UserDefaults.standard.set(monthlyIncome, forKey: "monthlyIncome")
    }
    
    var totalBudgeted: Double {
        budgets.reduce(0) { $0 + $1.allocatedAmount }
    }
    
    var totalSpent: Double {
        budgets.reduce(0) { $0 + $1.spentAmount }
    }
    
    var remainingBudget: Double {
        totalBudgeted - totalSpent
    }
    
    var budgetHealthScore: Double {
        BudgetCalculator.calculateBudgetHealthScore(budgets: budgets)
    }
    
    var alerts: [BudgetAlert] {
        BudgetCalculator.getBudgetAlerts(budgets: budgets)
    }
    
    func addBudget(category: ExpenseCategory, amount: Double) {
        let budget = Budget(
            category: category,
            allocatedAmount: amount,
            month: selectedMonth
        )
        dataService.addBudget(budget)
        showingAddBudget = false
    }
    
    func deleteBudget(_ budget: Budget) {
        dataService.deleteBudget(budget)
    }
    
    func deleteBudgets(at offsets: IndexSet) {
        offsets.forEach { index in
            let budget = budgets[index]
            deleteBudget(budget)
        }
    }
    
    func generateRecommendedBudgets() {
        guard monthlyIncome > 0 else { return }
        
        let recommended = BudgetCalculator.calculateRecommendedBudget(monthlyIncome: monthlyIncome)
        
        for (category, amount) in recommended {
            let budget = Budget(
                category: category,
                allocatedAmount: amount,
                month: selectedMonth
            )
            dataService.addBudget(budget)
        }
    }
}

