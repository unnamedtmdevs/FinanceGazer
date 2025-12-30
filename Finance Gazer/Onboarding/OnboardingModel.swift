//
//  OnboardingModel.swift
//  FinanceGaze
//

import Foundation

struct OnboardingStep: Identifiable {
    let id = UUID()
    let image: String
    let title: String
    let subtitle: String
    let gradient: [String]
}

class OnboardingData {
    static let steps: [OnboardingStep] = [
        OnboardingStep(
            image: "chart.line.uptrend.xyaxis.circle.fill",
            title: "Welcome to Finance Gazer",
            subtitle: "Your smart financial companion for tracking expenses, investments, and budgets.",
            gradient: ["ae2d27", "dfb492"]
        ),
        OnboardingStep(
            image: "dollarsign.circle.fill",
            title: "Track Expenses",
            subtitle: "Log and monitor your spending habits easily with real-time insights and categorization.",
            gradient: ["dfb492", "ffc934"]
        ),
        OnboardingStep(
            image: "chart.bar.fill",
            title: "Manage Investments",
            subtitle: "Get comprehensive insights into your portfolio with detailed analytics and performance tracking.",
            gradient: ["ffc934", "1ed55f"]
        ),
        OnboardingStep(
            image: "calendar.badge.clock",
            title: "Budget Management",
            subtitle: "Set smart budgets, receive alerts, and stay on top of your financial goals effortlessly.",
            gradient: ["1ed55f", "ae2d27"]
        ),
        OnboardingStep(
            image: "star.fill",
            title: "Get Started",
            subtitle: "Begin your journey to financial clarity and make informed decisions every day.",
            gradient: ["ae2d27", "ffc934"]
        )
    ]
}

