//
//  OnboardingViewModel.swift
//  FinanceGaze
//

import SwiftUI

class OnboardingViewModel: ObservableObject {
    @Published var currentPage = 0
    @AppStorage("hasSeenOnboarding") var hasSeenOnboarding: Bool = false
    
    let steps = OnboardingData.steps
    
    var isLastPage: Bool {
        currentPage == steps.count - 1
    }
    
    func nextPage() {
        if currentPage < steps.count - 1 {
            withAnimation {
                currentPage += 1
            }
        }
    }
    
    func previousPage() {
        if currentPage > 0 {
            withAnimation {
                currentPage -= 1
            }
        }
    }
    
    func skip() {
        hasSeenOnboarding = true
    }
    
    func complete() {
        hasSeenOnboarding = true
    }
}

