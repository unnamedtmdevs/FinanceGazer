//
//  DataSyncService.swift
//  FinanceGaze
//

import Foundation
import Combine

class DataSyncService: ObservableObject {
    static let shared = DataSyncService()
    
    @Published var expenses: [Expense] = []
    @Published var investments: [Investment] = []
    @Published var budgets: [Budget] = []
    
    private let expensesKey = "saved_expenses"
    private let investmentsKey = "saved_investments"
    private let budgetsKey = "saved_budgets"
    
    private init() {
        loadAllData()
    }
    
    // MARK: - Load Data
    func loadAllData() {
        loadExpenses()
        loadInvestments()
        loadBudgets()
    }
    
    private func loadExpenses() {
        if let data = UserDefaults.standard.data(forKey: expensesKey),
           let decoded = try? JSONDecoder().decode([Expense].self, from: data) {
            expenses = decoded
        }
    }
    
    private func loadInvestments() {
        if let data = UserDefaults.standard.data(forKey: investmentsKey),
           let decoded = try? JSONDecoder().decode([Investment].self, from: data) {
            investments = decoded
        }
    }
    
    private func loadBudgets() {
        if let data = UserDefaults.standard.data(forKey: budgetsKey),
           let decoded = try? JSONDecoder().decode([Budget].self, from: data) {
            budgets = decoded
        }
    }
    
    // MARK: - Save Data
    func saveExpenses() {
        if let encoded = try? JSONEncoder().encode(expenses) {
            UserDefaults.standard.set(encoded, forKey: expensesKey)
        }
    }
    
    func saveInvestments() {
        if let encoded = try? JSONEncoder().encode(investments) {
            UserDefaults.standard.set(encoded, forKey: investmentsKey)
        }
    }
    
    func saveBudgets() {
        if let encoded = try? JSONEncoder().encode(budgets) {
            UserDefaults.standard.set(encoded, forKey: budgetsKey)
        }
    }
    
    // MARK: - Expense Operations
    func addExpense(_ expense: Expense) {
        expenses.append(expense)
        saveExpenses()
        updateBudgetsAfterExpense(expense)
    }
    
    func deleteExpense(_ expense: Expense) {
        expenses.removeAll { $0.id == expense.id }
        saveExpenses()
    }
    
    func updateExpense(_ expense: Expense) {
        if let index = expenses.firstIndex(where: { $0.id == expense.id }) {
            expenses[index] = expense
            saveExpenses()
        }
    }
    
    // MARK: - Investment Operations
    func addInvestment(_ investment: Investment) {
        investments.append(investment)
        saveInvestments()
    }
    
    func deleteInvestment(_ investment: Investment) {
        investments.removeAll { $0.id == investment.id }
        saveInvestments()
    }
    
    func updateInvestment(_ investment: Investment) {
        if let index = investments.firstIndex(where: { $0.id == investment.id }) {
            investments[index] = investment
            saveInvestments()
        }
    }
    
    // MARK: - Budget Operations
    func addBudget(_ budget: Budget) {
        budgets.append(budget)
        saveBudgets()
    }
    
    func deleteBudget(_ budget: Budget) {
        budgets.removeAll { $0.id == budget.id }
        saveBudgets()
    }
    
    func updateBudget(_ budget: Budget) {
        if let index = budgets.firstIndex(where: { $0.id == budget.id }) {
            budgets[index] = budget
            saveBudgets()
        }
    }
    
    private func updateBudgetsAfterExpense(_ expense: Expense) {
        let currentMonth = expense.date.startOfMonth
        
        if let index = budgets.firstIndex(where: { 
            $0.category == expense.category && 
            $0.month.startOfMonth == currentMonth 
        }) {
            budgets[index].spentAmount += expense.amount
            saveBudgets()
        }
    }
    
    // MARK: - Reset Data
    func resetAllData() {
        expenses = []
        investments = []
        budgets = []
        saveExpenses()
        saveInvestments()
        saveBudgets()
    }
}

