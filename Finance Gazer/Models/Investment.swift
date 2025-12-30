//
//  Investment.swift
//  FinanceGaze
//

import Foundation

struct Investment: Identifiable, Codable {
    var id = UUID()
    var name: String
    var type: InvestmentType
    var initialAmount: Double
    var currentValue: Double
    var purchaseDate: Date
    var shares: Double
    
    var percentageChange: Double {
        guard initialAmount > 0 else { return 0 }
        return ((currentValue - initialAmount) / initialAmount) * 100
    }
    
    var profit: Double {
        return currentValue - initialAmount
    }
    
    init(name: String, type: InvestmentType, initialAmount: Double, currentValue: Double, purchaseDate: Date = Date(), shares: Double = 1.0) {
        self.name = name
        self.type = type
        self.initialAmount = initialAmount
        self.currentValue = currentValue
        self.purchaseDate = purchaseDate
        self.shares = shares
    }
}

enum InvestmentType: String, Codable, CaseIterable {
    case stocks = "Stocks"
    case bonds = "Bonds"
    case crypto = "Cryptocurrency"
    case realEstate = "Real Estate"
    case mutualFunds = "Mutual Funds"
    case etf = "ETF"
    case other = "Other"
    
    var icon: String {
        switch self {
        case .stocks: return "chart.line.uptrend.xyaxis"
        case .bonds: return "doc.plaintext"
        case .crypto: return "bitcoinsign.circle.fill"
        case .realEstate: return "house.fill"
        case .mutualFunds: return "building.columns.fill"
        case .etf: return "chart.bar.fill"
        case .other: return "dollarsign.circle.fill"
        }
    }
}

