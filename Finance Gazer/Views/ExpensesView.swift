//
//  ExpensesView.swift
//  FinanceGaze
//

import SwiftUI

struct ExpensesView: View {
    @StateObject private var viewModel = ExpensesViewModel()
    
    var body: some View {
        ZStack {
            // Background Gradient
            LinearGradient(
                gradient: Gradient(colors: [Color.bgSecondary, Color.bgTertiary]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header
                headerSection
                
                // Category Filter
                categoryFilter
                
                // Expense List
                if viewModel.filteredExpenses.isEmpty {
                    emptyStateView
                } else {
                    expenseList
                }
            }
        }
        .sheet(isPresented: $viewModel.showingAddExpense) {
            AddExpenseView(viewModel: viewModel)
        }
    }
    
    private var headerSection: some View {
        VStack(spacing: 12) {
            HStack {
                Text("Expenses")
                    .font(.system(size: 34, weight: .bold))
                    .foregroundColor(.white)
                
                Spacer()
                
                Button(action: {
                    viewModel.showingAddExpense = true
                }) {
                    Image(systemName: "plus.circle.fill")
                        .font(.system(size: 32))
                        .foregroundColor(.accentGreen)
                }
            }
            
            // Total Amount
            HStack {
                Text("Total:")
                    .font(.system(size: 16))
                    .foregroundColor(.white.opacity(0.8))
                
                Spacer()
                
                Text(viewModel.totalAmount.toCurrency())
                    .font(.system(size: 24, weight: .bold))
                    .foregroundColor(.white)
            }
            .padding()
            .glassEffect()
        }
        .padding()
    }
    
    private var categoryFilter: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                // All Categories
                CategoryFilterButton(
                    title: "All",
                    isSelected: viewModel.selectedCategory == nil,
                    action: { viewModel.selectedCategory = nil }
                )
                
                // Category Buttons
                ForEach(ExpenseCategory.allCases, id: \.self) { category in
                    CategoryFilterButton(
                        title: category.rawValue,
                        icon: category.icon,
                        isSelected: viewModel.selectedCategory == category,
                        action: { viewModel.selectedCategory = category }
                    )
                }
            }
            .padding(.horizontal)
        }
        .padding(.bottom, 10)
    }
    
    private var expenseList: some View {
        List {
            ForEach(viewModel.filteredExpenses) { expense in
                ExpenseRow(expense: expense)
                    .listRowBackground(Color.clear)
                    .listRowSeparator(.hidden)
            }
            .onDelete(perform: viewModel.deleteExpenses)
        }
        .listStyle(PlainListStyle())
        .background(Color.clear)
    }
    
    private var emptyStateView: some View {
        VStack(spacing: 20) {
            Image(systemName: "creditcard.circle")
                .resizable()
                .scaledToFit()
                .frame(width: 80, height: 80)
                .foregroundColor(.white.opacity(0.5))
            
            Text("No Expenses Yet")
                .font(.system(size: 24, weight: .bold))
                .foregroundColor(.white)
            
            Text("Track your spending by adding your first expense.")
                .font(.system(size: 16))
                .foregroundColor(.white.opacity(0.8))
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
            
            Button(action: {
                viewModel.showingAddExpense = true
            }) {
                Text("Add Expense")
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

struct ExpenseRow: View {
    let expense: Expense
    
    var body: some View {
        HStack(spacing: 15) {
            // Icon
            ZStack {
                Circle()
                    .fill(Color.accentRed.opacity(0.2))
                    .frame(width: 50, height: 50)
                
                Image(systemName: expense.category.icon)
                    .font(.system(size: 20))
                    .foregroundColor(.accentRed)
            }
            
            // Info
            VStack(alignment: .leading, spacing: 4) {
                Text(expense.category.rawValue)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                
                if !expense.notes.isEmpty {
                    Text(expense.notes)
                        .font(.system(size: 14))
                        .foregroundColor(.white.opacity(0.7))
                        .lineLimit(1)
                }
                
                Text(expense.date.toString())
                    .font(.system(size: 12))
                    .foregroundColor(.white.opacity(0.6))
            }
            
            Spacer()
            
            // Amount
            Text(expense.amount.toCurrency())
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(.white)
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white.opacity(0.15))
        )
        .padding(.vertical, 4)
    }
}

struct CategoryFilterButton: View {
    let title: String
    var icon: String = ""
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                if !icon.isEmpty {
                    Image(systemName: icon)
                        .font(.system(size: 14))
                }
                
                Text(title)
                    .font(.system(size: 14, weight: .medium))
            }
            .foregroundColor(isSelected ? .white : .white.opacity(0.7))
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(
                Capsule()
                    .fill(isSelected ? Color.accentGreen : Color.white.opacity(0.2))
            )
        }
    }
}

struct AddExpenseView: View {
    @Environment(\.presentationMode) var presentationMode
    @ObservedObject var viewModel: ExpensesViewModel
    
    @State private var amount: String = ""
    @State private var selectedCategory: ExpenseCategory = .food
    @State private var notes: String = ""
    @State private var isRecurring: Bool = false
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.bgPrimary.ignoresSafeArea()
                
                Form {
                    Section {
                        TextField("Amount", text: $amount)
                            .keyboardType(.decimalPad)
                        
                        Picker("Category", selection: $selectedCategory) {
                            ForEach(ExpenseCategory.allCases, id: \.self) { category in
                                HStack {
                                    Image(systemName: category.icon)
                                    Text(category.rawValue)
                                }
                                .tag(category)
                            }
                        }
                        
                        TextField("Notes (optional)", text: $notes)
                        
                        Toggle("Recurring", isOn: $isRecurring)
                    }
                }
            }
            .navigationTitle("Add Expense")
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
                            viewModel.addExpense(
                                amount: amountValue,
                                category: selectedCategory,
                                notes: notes,
                                isRecurring: isRecurring
                            )
                            presentationMode.wrappedValue.dismiss()
                        }
                    }
                    .disabled(amount.isEmpty || Double(amount) == nil)
                }
            }
        }
    }
}

