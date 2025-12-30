//
//  OnboardingView.swift
//  FinanceGaze
//

import SwiftUI

struct OnboardingView: View {
    @StateObject private var viewModel = OnboardingViewModel()
    
    var body: some View {
        ZStack {
            // Background Gradient
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(hex: viewModel.steps[viewModel.currentPage].gradient[0]),
                    Color(hex: viewModel.steps[viewModel.currentPage].gradient[1])
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Skip Button
                HStack {
                    Spacer()
                    if !viewModel.isLastPage {
                        Button(action: {
                            viewModel.skip()
                        }) {
                            Text("Skip")
                                .font(.system(size: 16, weight: .medium))
                                .foregroundColor(.white)
                                .padding(.horizontal, 20)
                                .padding(.vertical, 10)
                                .background(
                                    Capsule()
                                        .fill(Color.white.opacity(0.2))
                                )
                        }
                        .padding(.trailing, 20)
                        .padding(.top, 20)
                    }
                }
                
                // Content
                TabView(selection: $viewModel.currentPage) {
                    ForEach(Array(viewModel.steps.enumerated()), id: \.element.id) { index, step in
                        OnboardingStepView(step: step)
                            .tag(index)
                    }
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
                
                // Page Indicator
                HStack(spacing: 8) {
                    ForEach(0..<viewModel.steps.count, id: \.self) { index in
                        Circle()
                            .fill(viewModel.currentPage == index ? Color.white : Color.white.opacity(0.5))
                            .frame(width: 8, height: 8)
                            .scaleEffect(viewModel.currentPage == index ? 1.2 : 1.0)
                            .animation(.spring(), value: viewModel.currentPage)
                    }
                }
                .padding(.bottom, 20)
                
                // Action Button
                Button(action: {
                    if viewModel.isLastPage {
                        viewModel.complete()
                    } else {
                        viewModel.nextPage()
                    }
                }) {
                    HStack {
                        Text(viewModel.isLastPage ? "Get Started" : "Next")
                            .font(.system(size: 18, weight: .semibold))
                        
                        if !viewModel.isLastPage {
                            Image(systemName: "arrow.right")
                        }
                    }
                    .foregroundColor(Color(hex: viewModel.steps[viewModel.currentPage].gradient[0]))
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color.white)
                    )
                }
                .padding(.horizontal, 40)
                .padding(.bottom, 40)
            }
        }
    }
}

struct OnboardingStepView: View {
    let step: OnboardingStep
    
    var body: some View {
        VStack(spacing: 30) {
            Spacer()
            
            // Icon
            Image(systemName: step.image)
                .resizable()
                .scaledToFit()
                .frame(width: 120, height: 120)
                .foregroundColor(.white)
                .shadow(color: .black.opacity(0.2), radius: 10, x: 0, y: 5)
            
            VStack(spacing: 16) {
                // Title
                Text(step.title)
                    .font(.system(size: 32, weight: .bold))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                
                // Subtitle
                Text(step.subtitle)
                    .font(.system(size: 17, weight: .regular))
                    .foregroundColor(.white.opacity(0.9))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
            }
            
            Spacer()
        }
    }
}

