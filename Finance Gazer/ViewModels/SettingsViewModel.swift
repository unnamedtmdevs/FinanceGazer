//
//  SettingsViewModel.swift
//  FinanceGaze
//

import SwiftUI

class SettingsViewModel: ObservableObject {
    @Published var showingResetAlert = false
    @Published var showingAbout = false
    @AppStorage("monthlyIncome") var monthlyIncome: Double = 0
    @AppStorage("currencySymbol") var currencySymbol: String = "$"
    @AppStorage("hasSeenOnboarding") var hasSeenOnboarding: Bool = true
    
    private var dataService = DataSyncService.shared
    
    var appVersion: String {
        Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"
    }
    
    var buildNumber: String {
        Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "1"
    }
    
    func resetAllData() {
        dataService.resetAllData()
        monthlyIncome = 0
        showingResetAlert = false
    }
    
    func restartOnboarding() {
        hasSeenOnboarding = false
    }
    
    var totalExpenses: Int {
        dataService.expenses.count
    }
    
    var totalInvestments: Int {
        dataService.investments.count
    }
    
    var totalBudgets: Int {
        dataService.budgets.count
    }
}

