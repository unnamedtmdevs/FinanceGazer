//
//  Budget.swift
//  FinanceGaze
//

import Foundation

struct Budget: Identifiable, Codable {
    var id = UUID()
    var category: ExpenseCategory
    var allocatedAmount: Double
    var spentAmount: Double
    var month: Date
    var isActive: Bool
    
    var remainingAmount: Double {
        return allocatedAmount - spentAmount
    }
    
    var percentageUsed: Double {
        guard allocatedAmount > 0 else { return 0 }
        return (spentAmount / allocatedAmount) * 100
    }
    
    var isOverBudget: Bool {
        return spentAmount > allocatedAmount
    }
    
    init(category: ExpenseCategory, allocatedAmount: Double, spentAmount: Double = 0, month: Date = Date(), isActive: Bool = true) {
        self.category = category
        self.allocatedAmount = allocatedAmount
        self.spentAmount = spentAmount
        self.month = month
        self.isActive = isActive
    }
}

