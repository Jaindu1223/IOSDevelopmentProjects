//
//  ViewModel.swift
//  Week3
//
//  Created by Jaindu Gajanayake on 2025-10-17.
//

import Foundation
import Combine

class ViewModel: ObservableObject{
    @Published private(set) var counter:Int=0
    
    
    func increment() {
        counter += 1
    }
    
    func decrement() {
        counter -= 1
    }
    func resetCounter(){
        counter = 0
    }
}
