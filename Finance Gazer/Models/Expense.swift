//
//  Expense.swift
//  FinanceGaze
//

import Foundation

struct Expense: Identifiable, Codable {
    var id = UUID()
    var amount: Double
    var category: ExpenseCategory
    var date: Date
    var notes: String
    var isRecurring: Bool
    
    init(amount: Double, category: ExpenseCategory, date: Date = Date(), notes: String = "", isRecurring: Bool = false) {
        self.amount = amount
        self.category = category
        self.date = date
        self.notes = notes
        self.isRecurring = isRecurring
    }
}

enum ExpenseCategory: String, Codable, CaseIterable {
    case food = "Food & Dining"
    case transportation = "Transportation"
    case shopping = "Shopping"
    case entertainment = "Entertainment"
    case bills = "Bills & Utilities"
    case healthcare = "Healthcare"
    case education = "Education"
    case other = "Other"
    
    var icon: String {
        switch self {
        case .food: return "fork.knife"
        case .transportation: return "car.fill"
        case .shopping: return "cart.fill"
        case .entertainment: return "film.fill"
        case .bills: return "doc.text.fill"
        case .healthcare: return "heart.fill"
        case .education: return "book.fill"
        case .other: return "ellipsis.circle.fill"
        }
    }
}

