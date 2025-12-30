//
//  Finance_GazerApp.swift
//  FinanceGaze
//

import SwiftUI

@main
struct FinanceGazeApp: App {
    var body: some Scene {
        WindowGroup {
            // Всегда показываем ContentView
            // Он сначала проверит сервер, потом решит что показать
            ContentView()
        }
    }
}
