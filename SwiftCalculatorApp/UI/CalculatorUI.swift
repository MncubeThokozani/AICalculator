//
//  CalculatorUI.swift
//  SwiftCalculatorApp
//
//  Created by Thokozani Mncube on 2025/08/07.
//
import SwiftUI
import Foundation
import ConfettiSwiftUI

struct CalculatorView: View {
    @StateObject private var calculateViewModel : CalculateViewModel
    @StateObject private var scientificViewModel : ScientificViewModel
    init(calculateViewModel: CalculateViewModel) {
        self._calculateViewModel = StateObject(wrappedValue: calculateViewModel)
    }
    var body: some View {
        NavigationStack {
            GeometryReader { geometry in
                HStack {
                    Spacer()
                    NavigationLink(destination = ScientificViewModel(scientificViewModel: scientificViewModel)) {
                        Image("Scientific")
                            .resizable()
                            .frame(width: 40, height: 40)
                            .padding(10)
                    }
                    .navigationBarBackButtonHidden(true)
                }
                    
                    VStack(spacing: 0) {
                        HStack(spacing: 0) {
                            AiFeature(
                                operatorSymbol: calculateViewModel.lastOperator,
                                input: calculateViewModel.lastVal2.map { String($0) } ?? "",
                                value1: calculateViewModel.lastVal1,
                                explanation: $calculateViewModel.explanationText
                            )
                            .frame(width: geometry.size.width * 0.6, height: geometry.size.height * 0.5)
                            
                            VStack(alignment: .trailing, spacing: 10) {
                                
                                Text(calculateViewModel.buildExpression(value1: calculateViewModel.value1, operator: calculateViewModel.operators, input: calculateViewModel.input))
                                    .font(.system(size: 25, weight: .light))
                                    .frame(maxWidth: .infinity, alignment: .trailing)
                                
                                Text(calculateViewModel.result)
                                    .font(.system(size: 35, weight: .bold))
                                    .foregroundColor(.blue)
                                    .frame(maxWidth: .infinity, alignment: .trailing)
                                    .confettiCannon(trigger: $calculateViewModel.showConfetti, colors: [.red, .blue, .green], repetitions: 3, repetitionInterval: 0.2)
                                
                                Spacer()
                            }
                            .padding()
                            .frame(width: geometry.size.width * 0.4, height: geometry.size.height * 0.4)
                        }
                        
                        calculatorButtons
                            .frame(height: geometry.size.height * 0.45)
                            .padding()
                    }
                }
            }
        }
    
    
    var calculatorButtons: some View {
        let buttons: [[String]] = [
            ["C", "%", "÷"],
            ["7", "8", "9", "x"],
            ["4", "5", "6", "-"],
            ["1", "2", "3", "+"],
            ["0", ".", "⌫", "="]
        ]
        
        return VStack(spacing: 10) {
            ForEach(buttons, id: \.self) { row in
                HStack(spacing: 10) {
                    ForEach(row, id: \.self) { symbol in
                        Button(action: { calculateViewModel.handleButtonPress(symbol) }) {
                            Text(symbol)
                                .font(.system(size: 20))
                                .frame(maxWidth: .infinity, minHeight: 55)
                                .background(Color.gray.opacity(0.1))
                                .cornerRadius(8)
                        }
                    }
                }
            }
        }
    }
}

struct ContentView_Previews: PreviewProvider{
    static var previews: some View{
        let calculateViewModel: CalculateViewModel = CalculateViewModel()
        CalculatorView(calculateViewModel: calculateViewModel)
    }
}
