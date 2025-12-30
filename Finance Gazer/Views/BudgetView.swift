//
//  BudgetView.swift
//  FinanceGaze
//

import SwiftUI

struct BudgetView: View {
    @StateObject private var viewModel = BudgetViewModel()
    
    var body: some View {
        ZStack {
            // Background Gradient
            LinearGradient(
                gradient: Gradient(colors: [Color.accentYellow.opacity(0.6), Color.bgSecondary]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header
                headerSection
                
                // Summary
                summarySection
                
                // Budget List
                if viewModel.budgets.isEmpty {
                    emptyStateView
                } else {
                    budgetList
                }
            }
        }
        .sheet(isPresented: $viewModel.showingAddBudget) {
            AddBudgetView(viewModel: viewModel)
        }
    }
    
    private var headerSection: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("Budgets")
                    .font(.system(size: 34, weight: .bold))
                    .foregroundColor(.white)
                
                Text(viewModel.selectedMonth.toString(format: "MMMM yyyy"))
                    .font(.system(size: 16))
                    .foregroundColor(.white.opacity(0.8))
            }
            
            Spacer()
            
            Button(action: {
                viewModel.showingAddBudget = true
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
            // Budget Overview
            HStack(spacing: 15) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Budgeted")
                        .font(.system(size: 14))
                        .foregroundColor(.white.opacity(0.8))
                    
                    Text(viewModel.totalBudgeted.toCurrency())
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(.white)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .glassEffect()
                
                VStack(alignment: .leading, spacing: 8) {
                    Text("Spent")
                        .font(.system(size: 14))
                        .foregroundColor(.white.opacity(0.8))
                    
                    Text(viewModel.totalSpent.toCurrency())
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(.accentRed)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .glassEffect()
            }
            
            // Remaining Budget
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Text("Remaining")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.white)
                    
                    Spacer()
                    
                    Text(viewModel.remainingBudget.toCurrency())
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(viewModel.remainingBudget >= 0 ? .accentGreen : .accentRed)
                }
                
                GeometryReader { geometry in
                    ZStack(alignment: .leading) {
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color.white.opacity(0.2))
                            .frame(height: 8)
                        
                        if viewModel.totalBudgeted > 0 {
                            RoundedRectangle(cornerRadius: 8)
                                .fill(viewModel.totalSpent > viewModel.totalBudgeted ? Color.accentRed : Color.accentGreen)
                                .frame(
                                    width: min(geometry.size.width, geometry.size.width * (viewModel.totalSpent / viewModel.totalBudgeted)),
                                    height: 8
                                )
                        }
                    }
                }
                .frame(height: 8)
            }
            .padding()
            .glassEffect()
            
            // Budget Health Score
            HStack {
                Image(systemName: "heart.fill")
                    .foregroundColor(healthColor)
                
                Text("Health Score:")
                    .font(.system(size: 16))
                    .foregroundColor(.white)
                
                Spacer()
                
                Text(String(format: "%.0f%%", viewModel.budgetHealthScore))
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(healthColor)
            }
            .padding()
            .glassEffect()
        }
        .padding(.horizontal)
        .padding(.bottom, 10)
    }
    
    private var healthColor: Color {
        if viewModel.budgetHealthScore >= 70 {
            return .accentGreen
        } else if viewModel.budgetHealthScore >= 40 {
            return .accentYellow
        } else {
            return .accentRed
        }
    }
    
    private var budgetList: some View {
        List {
            ForEach(viewModel.budgets) { budget in
                BudgetRow(budget: budget)
                    .listRowBackground(Color.clear)
                    .listRowSeparator(.hidden)
            }
            .onDelete(perform: viewModel.deleteBudgets)
        }
        .listStyle(PlainListStyle())
        .background(Color.clear)
    }
    
    private var emptyStateView: some View {
        VStack(spacing: 20) {
            Image(systemName: "chart.pie.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 80, height: 80)
                .foregroundColor(.white.opacity(0.5))
            
            Text("No Budgets Set")
                .font(.system(size: 24, weight: .bold))
                .foregroundColor(.white)
            
            Text("Create budgets to manage your spending and reach your financial goals.")
                .font(.system(size: 16))
                .foregroundColor(.white.opacity(0.8))
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
            
            Button(action: {
                viewModel.showingAddBudget = true
            }) {
                Text("Add Budget")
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

struct BudgetRow: View {
    let budget: Budget
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: budget.category.icon)
                    .foregroundColor(.accentYellow)
                    .frame(width: 30)
                
                Text(budget.category.rawValue)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                
                Spacer()
                
                VStack(alignment: .trailing, spacing: 2) {
                    Text(budget.spentAmount.toCurrency())
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(.white)
                    
                    Text("of \(budget.allocatedAmount.toCurrency())")
                        .font(.system(size: 12))
                        .foregroundColor(.white.opacity(0.7))
                }
            }
            
            // Progress Bar
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 6)
                        .fill(Color.white.opacity(0.2))
                        .frame(height: 6)
                    
                    RoundedRectangle(cornerRadius: 6)
                        .fill(progressColor)
                        .frame(
                            width: min(geometry.size.width, geometry.size.width * (budget.percentageUsed / 100)),
                            height: 6
                        )
                }
            }
            .frame(height: 6)
            
            // Percentage
            HStack {
                Text(budget.percentageUsed.toPercentage() + " used")
                    .font(.system(size: 12))
                    .foregroundColor(.white.opacity(0.7))
                
                Spacer()
                
                if budget.isOverBudget {
                    Text("Over budget!")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundColor(.accentRed)
                } else {
                    Text(budget.remainingAmount.toCurrency() + " left")
                        .font(.system(size: 12))
                        .foregroundColor(.accentGreen)
                }
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white.opacity(0.15))
        )
        .padding(.vertical, 4)
    }
    
    private var progressColor: Color {
        if budget.isOverBudget {
            return .accentRed
        } else if budget.percentageUsed >= 80 {
            return .accentYellow
        } else {
            return .accentGreen
        }
    }
}

struct AddBudgetView: View {
    @Environment(\.presentationMode) var presentationMode
    @ObservedObject var viewModel: BudgetViewModel
    
    @State private var selectedCategory: ExpenseCategory = .food
    @State private var amount: String = ""
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.bgPrimary.ignoresSafeArea()
                
                Form {
                    Section {
                        Picker("Category", selection: $selectedCategory) {
                            ForEach(ExpenseCategory.allCases, id: \.self) { category in
                                HStack {
                                    Image(systemName: category.icon)
                                    Text(category.rawValue)
                                }
                                .tag(category)
                            }
                        }
                        
                        TextField("Budget Amount", text: $amount)
                            .keyboardType(.decimalPad)
                    }
                    
                    if viewModel.monthlyIncome > 0 {
                        Section(header: Text("Quick Actions")) {
                            Button("Generate Recommended Budgets") {
                                viewModel.generateRecommendedBudgets()
                                presentationMode.wrappedValue.dismiss()
                            }
                        }
                    }
                }
            }
            .navigationTitle("Add Budget")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        presentationMode.wrappedValue.dismiss()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        if let amountValue = Double(amount), amountValue > 0 {
                            viewModel.addBudget(category: selectedCategory, amount: amountValue)
                            presentationMode.wrappedValue.dismiss()
                        }
                    }
                    .disabled(amount.isEmpty || Double(amount) == nil)
                }
            }
        }
    }
}

