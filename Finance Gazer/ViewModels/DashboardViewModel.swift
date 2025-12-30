//
//  DashboardViewModel.swift
//  FinanceGaze
//

import SwiftUI
import Combine

class DashboardViewModel: ObservableObject {
    @Published var totalExpenses: Double = 0
    @Published var totalInvestments: Double = 0
    @Published var budgetHealth: Double = 100
    @Published var recentExpenses: [Expense] = []
    @Published var topInvestments: [Investment] = []
    @Published var alerts: [BudgetAlert] = []
    
    private var dataService = DataSyncService.shared
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        setupSubscriptions()
        refreshData()
    }
    
    private func setupSubscriptions() {
        dataService.$expenses
            .sink { [weak self] _ in
                self?.refreshData()
            }
            .store(in: &cancellables)
        
        dataService.$investments
            .sink { [weak self] _ in
                self?.refreshData()
            }
            .store(in: &cancellables)
        
        dataService.$budgets
            .sink { [weak self] _ in
                self?.refreshData()
            }
            .store(in: &cancellables)
    }
    
    func refreshData() {
        // Calculate total expenses for current month
        let startOfMonth = Date().startOfMonth
        let endOfMonth = Date().endOfMonth
        totalExpenses = HelperFunctions.totalExpenses(
            expenses: dataService.expenses,
            from: startOfMonth,
            to: endOfMonth
        )
        
        // Calculate total investment value
        totalInvestments = HelperFunctions.totalInvestmentValue(investments: dataService.investments)
        
        // Calculate budget health
        budgetHealth = BudgetCalculator.calculateBudgetHealthScore(budgets: dataService.budgets)
        
        // Get recent expenses (last 5)
        recentExpenses = Array(dataService.expenses.sorted { $0.date > $1.date }.prefix(5))
        
        // Get top investments (by value)
        topInvestments = Array(dataService.investments.sorted { $0.currentValue > $1.currentValue }.prefix(3))
        
        // Get budget alerts
        alerts = BudgetCalculator.getBudgetAlerts(budgets: dataService.budgets)
    }
    
    var totalInvestmentProfit: Double {
        HelperFunctions.totalInvestmentProfit(investments: dataService.investments)
    }
    
    var hasData: Bool {
        !dataService.expenses.isEmpty || !dataService.investments.isEmpty
    }
}

