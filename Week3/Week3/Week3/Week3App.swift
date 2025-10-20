//
//  Week3App.swift
//  Week3
//
//  Created by Jaindu Gajanayake on 2025-10-17.
//

import SwiftUI

@main
struct Week3App: App {
    @StateObject private var viewModel=ViewModel()
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(viewModel)
        }
    }
}
