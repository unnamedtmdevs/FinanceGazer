//
//  MainTabView.swift
//  FinanceGaze
//

import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        ZStack(alignment: .bottom) {
            // Tab Content
            TabView(selection: $selectedTab) {
                DashboardView()
                    .tag(0)
                
                ExpensesView()
                    .tag(1)
                
                InvestmentsView()
                    .tag(2)
                
                BudgetView()
                    .tag(3)
                
                SettingsView()
                    .tag(4)
            }
            .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
            
            // Custom Tab Bar
            CustomTabBar(selectedTab: $selectedTab)
        }
        .ignoresSafeArea(.keyboard)
    }
}

struct CustomTabBar: View {
    @Binding var selectedTab: Int
    
    let tabs: [(icon: String, title: String)] = [
        ("house.fill", "Home"),
        ("creditcard.fill", "Expenses"),
        ("chart.bar.fill", "Invest"),
        ("chart.pie.fill", "Budget"),
        ("gearshape.fill", "Settings")
    ]
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(0..<tabs.count, id: \.self) { index in
                Button(action: {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                        selectedTab = index
                    }
                }) {
                    VStack(spacing: 4) {
                        Image(systemName: tabs[index].icon)
                            .font(.system(size: 22))
                            .foregroundColor(selectedTab == index ? .white : .white.opacity(0.5))
                            .scaleEffect(selectedTab == index ? 1.1 : 1.0)
                        
                        Text(tabs[index].title)
                            .font(.system(size: 10, weight: selectedTab == index ? .semibold : .regular))
                            .foregroundColor(selectedTab == index ? .white : .white.opacity(0.5))
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
                }
            }
        }
        .padding(.horizontal)
        .padding(.top, 8)
        .padding(.bottom, 20)
        .background(
            ZStack {
                // Glassmorphism background
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.bgPrimary.opacity(0.9))
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(Color.white.opacity(0.2), lineWidth: 1)
                    )
                    .shadow(color: .black.opacity(0.2), radius: 10, x: 0, y: -5)
                
                // Active indicator
                GeometryReader { geometry in
                    let tabWidth = geometry.size.width / CGFloat(tabs.count)
                    
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color.accentGreen)
                        .frame(width: 60, height: 4)
                        .offset(x: tabWidth * CGFloat(selectedTab) + (tabWidth - 60) / 2, y: 0)
                        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: selectedTab)
                }
                .frame(height: 4)
            }
        )
        .padding(.horizontal, 10)
    }
}

