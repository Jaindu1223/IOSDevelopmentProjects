//
//  ContentView.swift
//  Week3
//
//  Created by Jaindu Gajanayake on 2025-10-17.
//

import SwiftUI

struct ContentView: View {
//    @State private var counter:Int=0
//    @StateObject var viewModel=ViewModel()
    @EnvironmentObject var viewModel: ViewModel
    
    var body: some View {
        VStack {
            Text("\(viewModel.counter)")
                .font(.largeTitle)
            CounterControlsView()
            
//            VStack{
//                HStack {
//                    Button("Increment"){
//                        viewModel.increment()
//                        
//                    }
//                    .buttonStyle(.borderedProminent)
//                    .tint(.green)
//                    
//                    Button("Decrement"){
//                        viewModel.decrement( )
//                    }
//                    .buttonStyle(.borderedProminent)
//                    .tint(.orange)
//                }
//                
//                Button("Reset"){
//                    viewModel.resetCounter()
//                }
//                .buttonStyle(.borderedProminent)
//                .tint(.red)
//            }
           
        }
        .padding()
    }
}

#Preview {
    ContentView()
        .environmentObject(ViewModel())
}
