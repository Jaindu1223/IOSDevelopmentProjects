//
//  ContentView.swift
//  Week2Tut
//
//  Created by Jaindu Gajanayake on 2025-10-10.
//

import SwiftUI

struct ContentView: View {
    @State private var width: String = ""
    @State private var height: String = ""
    @State private var weight: String = ""
    @State private var depth: String = ""
    @State private var calculatedCost: String = "0.00"
    @State private var errorMessage: String = ""
    @State private var useAdvancedPricing: Bool = false
    
    private var disablesCalculateButton: Bool {
        weight.isEmpty || height.isEmpty || width.isEmpty || depth.isEmpty
    }
    
    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [Color.blue.opacity(0.2), Color.green.opacity(0.5)]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 20) {
                Text("Parcel Cost Calculator")
                    .font(.largeTitle)
                    .bold()
                
                Toggle("Use Advanced Pricing", isOn: $useAdvancedPricing)
                    .padding(.horizontal)
                    .tint(.blue)
                
            
                HStack {
                    Text("Weight (kg):")
                        .bold()
                        .frame(width: 120, alignment: .trailing)
                    TextField("Enter weight", text: $weight)
                        .keyboardType(.decimalPad)
                        .textFieldStyle(.roundedBorder)
                        .frame(width: 150)
                }
                
                HStack {
                    Text("Height (cm):")
                        .bold()
                        .frame(width: 120, alignment: .trailing)
                    TextField("Enter height", text: $height)
                        .keyboardType(.decimalPad)
                        .textFieldStyle(.roundedBorder)
                        .frame(width: 150)
                }
                
                HStack {
                    Text("Width (cm):")
                        .bold()
                        .frame(width: 120, alignment: .trailing)
                    TextField("Enter width", text: $width)
                        .keyboardType(.decimalPad)
                        .textFieldStyle(.roundedBorder)
                        .frame(width: 150)
                }
                
                HStack {
                    Text("Depth (cm):")
                        .bold()
                        .frame(width: 120, alignment: .trailing)
                    TextField("Enter depth", text: $depth)
                        .keyboardType(.decimalPad)
                        .textFieldStyle(.roundedBorder)
                        .frame(width: 150)
                }
                
                Button("Calculate Cost") {
                    calculateCost()
                }
                .tint(.blue)
                .buttonStyle(.borderedProminent)
                .disabled(disablesCalculateButton)
                
        
                if !errorMessage.isEmpty {
                    Text(errorMessage)
                        .foregroundColor(.red)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
                
                Spacer()
                
                Text("Total Cost: £\(calculatedCost)")
                    .font(.title)
                    .bold()
                    .italic()
                    .padding(.top, 20)
            }
            .padding()
        }
    }
    
    private func calculateCost() {
        errorMessage = ""
        calculatedCost = "0.00"
        
        guard let weightValue = Double(weight),
              let heightValue = Double(height),
              let widthValue = Double(width),
              let depthValue = Double(depth),
              weightValue > 0, heightValue > 0, widthValue > 0, depthValue > 0 else {
            errorMessage = " Please enter valid numbers greater than 0."
            return
        }
        
        if useAdvancedPricing {
            calculateAdvancedCost(weight: weightValue, height: heightValue, width: widthValue, depth: depthValue)
        } else {
            calculateBasicCost(weight: weightValue, height: heightValue, width: widthValue, depth: depthValue)
        }
    }
    
    private func calculateBasicCost(weight: Double, height: Double, width: Double, depth: Double) {
        let volume = height * width * depth
        var totalCost = 3.00
        totalCost += 0.50 * weight
        totalCost += 0.10 * (volume / 1000)
        totalCost = max(totalCost, 4.00)
        calculatedCost = String(format: "%.2f", totalCost)
    }
    
    private func calculateAdvancedCost(weight: Double, height: Double, width: Double, depth: Double) {
        if weight > 30 {
            errorMessage = "Max weight: 30kg"
            return
        }
        if height > 150 || width > 150 || depth > 150 {
            errorMessage = "Max dimension: 150cm"
            return
        }
        
        let volume = height * width * depth
        let dimensionalWeight = volume / 5000
        let chargeableWeight = max(weight, dimensionalWeight)
        var totalCost = 2.50
        totalCost += 1.50 * chargeableWeight
        totalCost += 0.75 * (volume / 1000)
        
        if weight > 20 {
            totalCost *= 1.50
        } else if weight > 10 {
            totalCost *= 1.25
        }
        totalCost = max(totalCost, 5.00)
        calculatedCost = String(format: "%.2f", totalCost)
    }
}

#Preview {
    ContentView()
}
