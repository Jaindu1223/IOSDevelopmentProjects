//
//  CounterControlsView.swift
//  Week3
//
//  Created by Jaindu Gajanayake on 2025-10-17.
//

import SwiftUI

struct CounterControlsView: View {
//    @Binding var counter:Int
//    @ObservedObject var viewModel:ViewModel
    @EnvironmentObject var viewModel:ViewModel
    
    var body: some View {
        VStack{
            HStack {
                Button("Increment"){
                    viewModel.increment()
                    
                }
                .buttonStyle(.borderedProminent)
                .tint(.green)
                
                Button("Decrement"){
                    viewModel.decrement()
                }
                .buttonStyle(.borderedProminent)
                .tint(.orange)
            }
            
            Button("Reset"){
                viewModel.resetCounter()
            }
            .buttonStyle(.borderedProminent)
            .tint(.red)
        }
    }
}

#Preview {
//    CounterControlsView(viewModel:ViewModel())
    CounterControlsView()
        .environmentObject(ViewModel())
}
