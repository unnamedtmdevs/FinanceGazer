//
//  InvestmentsView.swift
//  FinanceGaze
//

import SwiftUI

struct InvestmentsView: View {
    @StateObject private var viewModel = InvestmentsViewModel()
    
    var body: some View {
        ZStack {
            // Background Gradient
            LinearGradient(
                gradient: Gradient(colors: [Color.bgTertiary, Color.accentGreen.opacity(0.6)]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header
                headerSection
                
                // Summary Cards
                summarySection
                
                // Investment List
                if viewModel.filteredInvestments.isEmpty {
                    emptyStateView
                } else {
                    investmentList
                }
            }
        }
        .sheet(isPresented: $viewModel.showingAddInvestment) {
            AddInvestmentView(viewModel: viewModel)
        }
    }
    
    private var headerSection: some View {
        HStack {
            Text("Investments")
                .font(.system(size: 34, weight: .bold))
                .foregroundColor(.white)
            
            Spacer()
            
            Button(action: {
                viewModel.showingAddInvestment = true
            }) {
                Image(systemName: "plus.circle.fill")
                    .font(.system(size: 32))
                    .foregroundColor(.accentGreen)
            }
        }
        .padding()
    }
    
    private var summarySection: some View {
        VStack(spacing: 15) {
            HStack(spacing: 15) {
                // Total Value
                VStack(alignment: .leading, spacing: 8) {
                    Text("Total Value")
                        .font(.system(size: 14))
                        .foregroundColor(.white.opacity(0.8))
                    
                    Text(viewModel.totalValue.toCurrency())
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(.white)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .glassEffect()
                
                // Total Profit
                VStack(alignment: .leading, spacing: 8) {
                    Text("Total Profit")
                        .font(.system(size: 14))
                        .foregroundColor(.white.opacity(0.8))
                    
                    Text(viewModel.totalProfit.toCurrency())
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(viewModel.totalProfit >= 0 ? .accentGreen : .accentRed)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .glassEffect()
            }
            
            // Percentage Change
            HStack {
                Image(systemName: viewModel.totalProfitPercentage >= 0 ? "arrow.up.right" : "arrow.down.right")
                    .foregroundColor(viewModel.totalProfitPercentage >= 0 ? .accentGreen : .accentRed)
                
                Text(viewModel.totalProfitPercentage >= 0 ? "+\(viewModel.totalProfitPercentage.toPercentage())" : viewModel.totalProfitPercentage.toPercentage())
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(viewModel.totalProfitPercentage >= 0 ? .accentGreen : .accentRed)
                
                Spacer()
                
                Text("Overall Return")
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.8))
            }
            .padding()
            .glassEffect()
        }
        .padding(.horizontal)
        .padding(.bottom, 10)
    }
    
    private var investmentList: some View {
        List {
            ForEach(viewModel.filteredInvestments) { investment in
                InvestmentRow(investment: investment)
                    .listRowBackground(Color.clear)
                    .listRowSeparator(.hidden)
            }
            .onDelete(perform: viewModel.deleteInvestments)
        }
        .listStyle(PlainListStyle())
        .background(Color.clear)
    }
    
    private var emptyStateView: some View {
        VStack(spacing: 20) {
            Image(systemName: "chart.bar.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 80, height: 80)
                .foregroundColor(.white.opacity(0.5))
            
            Text("No Investments Yet")
                .font(.system(size: 24, weight: .bold))
                .foregroundColor(.white)
            
            Text("Start building your portfolio by adding your first investment.")
                .font(.system(size: 16))
                .foregroundColor(.white.opacity(0.8))
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
            
            Button(action: {
                viewModel.showingAddInvestment = true
            }) {
                Text("Add Investment")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                    .padding(.horizontal, 30)
                    .padding(.vertical, 12)
                    .background(
                        Capsule()
                            .fill(Color.accentGreen)
                    )
            }
            .padding(.top, 10)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

struct InvestmentRow: View {
    let investment: Investment
    
    var body: some View {
        HStack(spacing: 15) {
            // Icon
            ZStack {
                Circle()
                    .fill(Color.accentGreen.opacity(0.2))
                    .frame(width: 50, height: 50)
                
                Image(systemName: investment.type.icon)
                    .font(.system(size: 20))
                    .foregroundColor(.accentGreen)
            }
            
            // Info
            VStack(alignment: .leading, spacing: 4) {
                Text(investment.name)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                
                Text(investment.type.rawValue)
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.7))
                
                Text("Initial: \(investment.initialAmount.toCurrency())")
                    .font(.system(size: 12))
                    .foregroundColor(.white.opacity(0.6))
            }
            
            Spacer()
            
            // Value & Change
            VStack(alignment: .trailing, spacing: 4) {
                Text(investment.currentValue.toCurrency())
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(.white)
                
                Text(investment.percentageChange >= 0 ? "+\(investment.percentageChange.toPercentage())" : investment.percentageChange.toPercentage())
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(investment.percentageChange >= 0 ? .accentGreen : .accentRed)
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white.opacity(0.15))
        )
        .padding(.vertical, 4)
    }
}

struct AddInvestmentView: View {
    @Environment(\.presentationMode) var presentationMode
    @ObservedObject var viewModel: InvestmentsViewModel
    
    @State private var name: String = ""
    @State private var selectedType: InvestmentType = .stocks
    @State private var initialAmount: String = ""
    @State private var currentValue: String = ""
    @State private var shares: String = "1.0"
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.bgPrimary.ignoresSafeArea()
                
                Form {
                    Section {
                        TextField("Investment Name", text: $name)
                        
                        Picker("Type", selection: $selectedType) {
                            ForEach(InvestmentType.allCases, id: \.self) { type in
                                HStack {
                                    Image(systemName: type.icon)
                                    Text(type.rawValue)
                                }
                                .tag(type)
                            }
                        }
                        
                        TextField("Initial Amount", text: $initialAmount)
                            .keyboardType(.decimalPad)
                        
                        TextField("Current Value", text: $currentValue)
                            .keyboardType(.decimalPad)
                        
                        TextField("Shares/Units", text: $shares)
                            .keyboardType(.decimalPad)
                    }
                }
            }
            .navigationTitle("Add Investment")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        presentationMode.wrappedValue.dismiss()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        if !name.isEmpty,
                           let initialAmountValue = Double(initialAmount),
                           let currentValueValue = Double(currentValue),
                           let sharesValue = Double(shares),
                           initialAmountValue > 0 {
                            viewModel.addInvestment(
                                name: name,
                                type: selectedType,
                                initialAmount: initialAmountValue,
                                currentValue: currentValueValue,
                                shares: sharesValue
                            )
                            presentationMode.wrappedValue.dismiss()
                        }
                    }
                    .disabled(name.isEmpty || initialAmount.isEmpty || currentValue.isEmpty)
                }
            }
        }
    }
}

