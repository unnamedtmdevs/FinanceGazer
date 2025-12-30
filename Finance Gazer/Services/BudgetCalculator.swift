//
//  BudgetCalculator.swift
//  FinanceGaze
//

import Foundation

class BudgetCalculator {
    
    // Calculate recommended budget based on income (50/30/20 rule)
    static func calculateRecommendedBudget(monthlyIncome: Double) -> [ExpenseCategory: Double] {
        let necessities = monthlyIncome * 0.50  // 50% for necessities
        let wants = monthlyIncome * 0.30         // 30% for wants
        let savings = monthlyIncome * 0.20       // 20% for savings
        
        return [
            .bills: necessities * 0.40,
            .food: necessities * 0.35,
            .transportation: necessities * 0.15,
            .healthcare: necessities * 0.10,
            .entertainment: wants * 0.50,
            .shopping: wants * 0.30,
            .education: wants * 0.20,
            .other: savings
        ]
    }
    
    // Calculate spending rate
    static func calculateSpendingRate(expenses: [Expense], for period: TimeInterval) -> Double {
        let total = expenses.reduce(0) { $0 + $1.amount }
        let days = period / (24 * 60 * 60)
        return days > 0 ? total / days : 0
    }
    
    // Predict end of month spending
    static func predictMonthEndSpending(currentSpending: Double, daysElapsed: Int, daysInMonth: Int) -> Double {
        guard daysElapsed > 0 else { return currentSpending }
        let dailyAverage = currentSpending / Double(daysElapsed)
        return dailyAverage * Double(daysInMonth)
    }
    
    // Calculate savings potential
    static func calculateSavingsPotential(income: Double, expenses: [Expense]) -> Double {
        let totalExpenses = expenses.reduce(0) { $0 + $1.amount }
        return max(0, income - totalExpenses)
    }
    
    // Calculate budget health score (0-100)
    static func calculateBudgetHealthScore(budgets: [Budget]) -> Double {
        guard !budgets.isEmpty else { return 100 }
        
        let scores = budgets.map { budget -> Double in
            if budget.isOverBudget {
                return 0
            } else if budget.percentageUsed <= 80 {
                return 100
            } else {
                // Linear decrease from 100 to 50 between 80% and 100%
                return 100 - ((budget.percentageUsed - 80) * 2.5)
            }
        }
        
        return scores.reduce(0, +) / Double(scores.count)
    }
    
    // Get budget alerts
    static func getBudgetAlerts(budgets: [Budget]) -> [BudgetAlert] {
        var alerts: [BudgetAlert] = []
        
        for budget in budgets {
            if budget.isOverBudget {
                alerts.append(BudgetAlert(
                    category: budget.category,
                    severity: .critical,
                    message: "You've exceeded your \(budget.category.rawValue) budget by \(abs(budget.remainingAmount).toCurrency())"
                ))
            } else if budget.percentageUsed >= 90 {
                alerts.append(BudgetAlert(
                    category: budget.category,
                    severity: .warning,
                    message: "You've used \(budget.percentageUsed.toPercentage()) of your \(budget.category.rawValue) budget"
                ))
            } else if budget.percentageUsed >= 80 {
                alerts.append(BudgetAlert(
                    category: budget.category,
                    severity: .info,
                    message: "You're approaching your \(budget.category.rawValue) budget limit"
                ))
            }
        }
        
        return alerts
    }
}

struct BudgetAlert: Identifiable {
    let id = UUID()
    let category: ExpenseCategory
    let severity: AlertSeverity
    let message: String
}

enum AlertSeverity {
    case info
    case warning
    case critical
    
    var color: String {
        switch self {
        case .info: return "1ed55f"
        case .warning: return "ffff03"
        case .critical: return "eb262f"
        }
    }
}

