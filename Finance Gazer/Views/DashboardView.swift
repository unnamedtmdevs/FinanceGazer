//
//  DashboardView.swift
//  FinanceGaze
//

import SwiftUI

struct DashboardView: View {
    @StateObject private var viewModel = DashboardViewModel()
    
    var body: some View {
        ZStack {
            // Background Gradient
            LinearGradient(
                gradient: Gradient(colors: [Color.bgPrimary, Color.bgSecondary]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 20) {
                    // Header
                    headerSection
                    
                    // Summary Cards
                    summaryCards
                    
                    // Budget Health
                    budgetHealthCard
                    
                    // Alerts
                    if !viewModel.alerts.isEmpty {
                        alertsSection
                    }
                    
                    // Recent Expenses
                    if !viewModel.recentExpenses.isEmpty {
                        recentExpensesSection
                    }
                    
                    // Top Investments
                    if !viewModel.topInvestments.isEmpty {
                        topInvestmentsSection
                    }
                    
                    // Empty State
                    if !viewModel.hasData {
                        emptyStateView
                    }
                }
                .padding()
            }
        }
        .onAppear {
            viewModel.refreshData()
        }
    }
    
    private var headerSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Dashboard")
                .font(.system(size: 34, weight: .bold))
                .foregroundColor(.white)
            
            Text(Date().toString(format: "EEEE, MMM dd"))
                .font(.system(size: 16))
                .foregroundColor(.white.opacity(0.8))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    
    private var summaryCards: some View {
        HStack(spacing: 15) {
            // Expenses Card
            VStack(alignment: .leading, spacing: 8) {
                Image(systemName: "creditcard.fill")
                    .font(.system(size: 24))
                    .foregroundColor(.accentRed)
                
                Text("Expenses")
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.8))
                
                Text(viewModel.totalExpenses.toCurrency())
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(.white)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .glassEffect()
            
            // Investments Card
            VStack(alignment: .leading, spacing: 8) {
                Image(systemName: "chart.line.uptrend.xyaxis")
                    .font(.system(size: 24))
                    .foregroundColor(.accentGreen)
                
                Text("Investments")
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.8))
                
                Text(viewModel.totalInvestments.toCurrency())
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(.white)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .glassEffect()
        }
    }
    
    private var budgetHealthCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "heart.fill")
                    .foregroundColor(healthColor)
                
                Text("Budget Health")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.white)
                
                Spacer()
                
                Text(String(format: "%.0f%%", viewModel.budgetHealth))
                    .font(.system(size: 24, weight: .bold))
                    .foregroundColor(healthColor)
            }
            
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.white.opacity(0.2))
                        .frame(height: 8)
                    
                    RoundedRectangle(cornerRadius: 8)
                        .fill(healthColor)
                        .frame(width: geometry.size.width * (viewModel.budgetHealth / 100), height: 8)
                }
            }
            .frame(height: 8)
        }
        .padding()
        .glassEffect()
    }
    
    private var healthColor: Color {
        if viewModel.budgetHealth >= 70 {
            return .accentGreen
        } else if viewModel.budgetHealth >= 40 {
            return .accentYellow
        } else {
            return .accentRed
        }
    }
    
    private var alertsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Alerts")
                .font(.system(size: 20, weight: .semibold))
                .foregroundColor(.white)
            
            ForEach(viewModel.alerts) { alert in
                HStack {
                    Image(systemName: "exclamationmark.triangle.fill")
                        .foregroundColor(Color(hex: alert.severity.color))
                    
                    Text(alert.message)
                        .font(.system(size: 14))
                        .foregroundColor(.white)
                    
                    Spacer()
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.white.opacity(0.1))
                )
            }
        }
    }
    
    private var recentExpensesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Recent Expenses")
                .font(.system(size: 20, weight: .semibold))
                .foregroundColor(.white)
            
            ForEach(viewModel.recentExpenses) { expense in
                HStack {
                    Image(systemName: expense.category.icon)
                        .foregroundColor(.accentYellow)
                        .frame(width: 40)
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(expense.category.rawValue)
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(.white)
                        
                        if !expense.notes.isEmpty {
                            Text(expense.notes)
                                .font(.system(size: 12))
                                .foregroundColor(.white.opacity(0.7))
                        }
                    }
                    
                    Spacer()
                    
                    VStack(alignment: .trailing, spacing: 4) {
                        Text(expense.amount.toCurrency())
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.white)
                        
                        Text(expense.date.toString(format: "MMM dd"))
                            .font(.system(size: 12))
                            .foregroundColor(.white.opacity(0.7))
                    }
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.white.opacity(0.1))
                )
            }
        }
    }
    
    private var topInvestmentsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Top Investments")
                .font(.system(size: 20, weight: .semibold))
                .foregroundColor(.white)
            
            ForEach(viewModel.topInvestments) { investment in
                HStack {
                    Image(systemName: investment.type.icon)
                        .foregroundColor(.accentGreen)
                        .frame(width: 40)
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(investment.name)
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(.white)
                        
                        Text(investment.type.rawValue)
                            .font(.system(size: 12))
                            .foregroundColor(.white.opacity(0.7))
                    }
                    
                    Spacer()
                    
                    VStack(alignment: .trailing, spacing: 4) {
                        Text(investment.currentValue.toCurrency())
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.white)
                        
                        Text(investment.percentageChange >= 0 ? "+\(investment.percentageChange.toPercentage())" : investment.percentageChange.toPercentage())
                            .font(.system(size: 12))
                            .foregroundColor(investment.percentageChange >= 0 ? .accentGreen : .accentRed)
                    }
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.white.opacity(0.1))
                )
            }
        }
    }
    
    private var emptyStateView: some View {
        VStack(spacing: 20) {
            Image(systemName: "chart.line.uptrend.xyaxis.circle")
                .resizable()
                .scaledToFit()
                .frame(width: 80, height: 80)
                .foregroundColor(.white.opacity(0.5))
            
            Text("Start Your Financial Journey")
                .font(.system(size: 24, weight: .bold))
                .foregroundColor(.white)
            
            Text("Add your first expense or investment to see your dashboard come to life.")
                .font(.system(size: 16))
                .foregroundColor(.white.opacity(0.8))
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
        }
        .padding(.top, 60)
    }
}

