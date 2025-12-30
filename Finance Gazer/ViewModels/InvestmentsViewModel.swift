//
//  InvestmentsViewModel.swift
//  FinanceGaze
//

import SwiftUI
import Combine

class InvestmentsViewModel: ObservableObject {
    @Published var investments: [Investment] = []
    @Published var selectedType: InvestmentType?
    @Published var showingAddInvestment = false
    @Published var searchText = ""
    
    private var dataService = DataSyncService.shared
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        setupSubscriptions()
    }
    
    private func setupSubscriptions() {
        dataService.$investments
            .sink { [weak self] investments in
                self?.investments = investments.sorted { $0.currentValue > $1.currentValue }
            }
            .store(in: &cancellables)
    }
    
    var filteredInvestments: [Investment] {
        var result = investments
        
        if let type = selectedType {
            result = result.filter { $0.type == type }
        }
        
        if !searchText.isEmpty {
            result = result.filter { 
                $0.name.localizedCaseInsensitiveContains(searchText) ||
                $0.type.rawValue.localizedCaseInsensitiveContains(searchText)
            }
        }
        
        return result
    }
    
    var totalValue: Double {
        HelperFunctions.totalInvestmentValue(investments: investments)
    }
    
    var totalProfit: Double {
        HelperFunctions.totalInvestmentProfit(investments: investments)
    }
    
    var totalProfitPercentage: Double {
        let totalInitial = investments.reduce(0) { $0 + $1.initialAmount }
        guard totalInitial > 0 else { return 0 }
        return (totalProfit / totalInitial) * 100
    }
    
    func addInvestment(name: String, type: InvestmentType, initialAmount: Double, currentValue: Double, shares: Double) {
        let investment = Investment(
            name: name,
            type: type,
            initialAmount: initialAmount,
            currentValue: currentValue,
            shares: shares
        )
        dataService.addInvestment(investment)
        showingAddInvestment = false
    }
    
    func deleteInvestment(_ investment: Investment) {
        dataService.deleteInvestment(investment)
    }
    
    func deleteInvestments(at offsets: IndexSet) {
        offsets.forEach { index in
            let investment = filteredInvestments[index]
            deleteInvestment(investment)
        }
    }
    
    func updateInvestmentValue(_ investment: Investment, newValue: Double) {
        var updated = investment
        updated.currentValue = newValue
        dataService.updateInvestment(updated)
    }
}

