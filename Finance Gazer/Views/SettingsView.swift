//
//  SettingsView.swift
//  FinanceGaze
//

import SwiftUI

struct SettingsView: View {
    @StateObject private var viewModel = SettingsViewModel()
    
    var body: some View {
        ZStack {
            // Background Gradient
            LinearGradient(
                gradient: Gradient(colors: [Color.bgPrimary, Color.bgTertiary]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 20) {
                    // Header
                    headerSection
                    
                    // Income Section
                    incomeSection
                    
                    // Statistics Section
                    statisticsSection
                    
                    // Preferences Section
                    preferencesSection
                    
                    // Actions Section
                    actionsSection
                    
                    // About Section
                    aboutSection
                }
                .padding()
            }
        }
        .alert("Reset All Data", isPresented: $viewModel.showingResetAlert) {
            Button("Cancel", role: .cancel) { }
            Button("Reset", role: .destructive) {
                viewModel.resetAllData()
            }
        } message: {
            Text("Are you sure you want to reset all data? This action cannot be undone.")
        }
    }
    
    private var headerSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Settings")
                .font(.system(size: 34, weight: .bold))
                .foregroundColor(.white)
            
            Text("Manage your preferences")
                .font(.system(size: 16))
                .foregroundColor(.white.opacity(0.8))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    
    private var incomeSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Monthly Income")
                .font(.system(size: 20, weight: .semibold))
                .foregroundColor(.white)
            
            HStack {
                Text("$")
                    .font(.system(size: 18))
                    .foregroundColor(.white)
                
                TextField("Enter amount", value: $viewModel.monthlyIncome, format: .number)
                    .keyboardType(.decimalPad)
                    .font(.system(size: 18))
                    .foregroundColor(.white)
                    .textFieldStyle(PlainTextFieldStyle())
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.white.opacity(0.2))
            )
            
            Text("Used for budget recommendations")
                .font(.system(size: 12))
                .foregroundColor(.white.opacity(0.6))
        }
        .padding()
        .glassEffect()
    }
    
    private var statisticsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Statistics")
                .font(.system(size: 20, weight: .semibold))
                .foregroundColor(.white)
            
            HStack(spacing: 15) {
                StatCard(title: "Expenses", value: "\(viewModel.totalExpenses)", icon: "creditcard.fill")
                StatCard(title: "Investments", value: "\(viewModel.totalInvestments)", icon: "chart.bar.fill")
                StatCard(title: "Budgets", value: "\(viewModel.totalBudgets)", icon: "chart.pie.fill")
            }
        }
        .padding()
        .glassEffect()
    }
    
    private var preferencesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Preferences")
                .font(.system(size: 20, weight: .semibold))
                .foregroundColor(.white)
            
            HStack {
                Image(systemName: "dollarsign.circle.fill")
                    .foregroundColor(.accentYellow)
                
                Text("Currency Symbol")
                    .foregroundColor(.white)
                
                Spacer()
                
                TextField("$", text: $viewModel.currencySymbol)
                    .frame(width: 40)
                    .multilineTextAlignment(.trailing)
                    .foregroundColor(.white)
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.white.opacity(0.1))
            )
        }
        .padding()
        .glassEffect()
    }
    
    private var actionsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Actions")
                .font(.system(size: 20, weight: .semibold))
                .foregroundColor(.white)
            
            Button(action: {
                viewModel.restartOnboarding()
            }) {
                HStack {
                    Image(systemName: "arrow.counterclockwise.circle.fill")
                        .foregroundColor(.accentGreen)
                    
                    Text("Restart Onboarding")
                        .foregroundColor(.white)
                    
                    Spacer()
                    
                    Image(systemName: "chevron.right")
                        .foregroundColor(.white.opacity(0.5))
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.white.opacity(0.1))
                )
            }
            
            Button(action: {
                viewModel.showingResetAlert = true
            }) {
                HStack {
                    Image(systemName: "trash.fill")
                        .foregroundColor(.accentRed)
                    
                    Text("Reset All Data")
                        .foregroundColor(.accentRed)
                    
                    Spacer()
                    
                    Image(systemName: "chevron.right")
                        .foregroundColor(.white.opacity(0.5))
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.white.opacity(0.1))
                )
            }
        }
        .padding()
        .glassEffect()
    }
    
    private var aboutSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("About")
                .font(.system(size: 20, weight: .semibold))
                .foregroundColor(.white)
            
            VStack(spacing: 10) {
                HStack {
                    Text("App Version")
                        .foregroundColor(.white.opacity(0.8))
                    
                    Spacer()
                    
                    Text(viewModel.appVersion)
                        .foregroundColor(.white)
                }
                
                HStack {
                    Text("Build")
                        .foregroundColor(.white.opacity(0.8))
                    
                    Spacer()
                    
                    Text(viewModel.buildNumber)
                        .foregroundColor(.white)
                }
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.white.opacity(0.1))
            )
            
            VStack(alignment: .leading, spacing: 8) {
                Text("FinanceGaze")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                
                Text("Your smart financial companion for tracking expenses, investments, and budgets.")
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.7))
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.white.opacity(0.1))
            )
        }
        .padding()
        .glassEffect()
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 24))
                .foregroundColor(.accentGreen)
            
            Text(value)
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.white)
            
            Text(title)
                .font(.system(size: 12))
                .foregroundColor(.white.opacity(0.7))
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.white.opacity(0.1))
        )
    }
}

