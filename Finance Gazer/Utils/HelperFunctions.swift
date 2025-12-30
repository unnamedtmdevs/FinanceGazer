//
//  HelperFunctions.swift
//  FinanceGaze
//

import Foundation

class HelperFunctions {
    
    // Calculate total expenses for a given period
    static func totalExpenses(expenses: [Expense], from startDate: Date, to endDate: Date) -> Double {
        return expenses
            .filter { $0.date >= startDate && $0.date <= endDate }
            .reduce(0) { $0 + $1.amount }
    }
    
    // Calculate category-wise expenses
    static func expensesByCategory(expenses: [Expense], category: ExpenseCategory) -> Double {
        return expenses
            .filter { $0.category == category }
            .reduce(0) { $0 + $1.amount }
    }
    
    // Calculate total investment value
    static func totalInvestmentValue(investments: [Investment]) -> Double {
        return investments.reduce(0) { $0 + $1.currentValue }
    }
    
    // Calculate total investment profit/loss
    static func totalInvestmentProfit(investments: [Investment]) -> Double {
        return investments.reduce(0) { $0 + $1.profit }
    }
    
    // Generate chart data for expenses
    static func generateExpenseChartData(expenses: [Expense]) -> [(ExpenseCategory, Double)] {
        var categoryTotals: [ExpenseCategory: Double] = [:]
        
        for expense in expenses {
            categoryTotals[expense.category, default: 0] += expense.amount
        }
        
        return categoryTotals.sorted { $0.value > $1.value }
    }
    
    // Check if budget alert needed
    static func needsBudgetAlert(budget: Budget) -> Bool {
        return budget.percentageUsed >= 80 && !budget.isOverBudget
    }
    
    // Format large numbers
    static func formatLargeNumber(_ number: Double) -> String {
        if number >= 1_000_000 {
            return String(format: "%.1fM", number / 1_000_000)
        } else if number >= 1_000 {
            return String(format: "%.1fK", number / 1_000)
        }
        return String(format: "%.0f", number)
    }
}

