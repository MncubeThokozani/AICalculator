//
//  ScientificUI.swift
//  SwiftCalculatorApp
//
//  Created by Thokozani Mncube on 2025/08/07.
//

import SwiftUI
import Foundation
import ConfettiSwiftUI

struct ScientificView: View {
    @StateObject private var scientificViewModel: ScientificViewModel
    init(scientificViewModel: ScientificViewModel) {
        self._scientificViewModel = StateObject(wrappedValue: scientificViewModel)
    }
    
    var body: some View {
        NavigationStack {
            GeometryReader { geometry in
                HStack {
                    Spacer()
                    NavigationLink {
                        SimpleCalculatorView(calculateViewModel: CalculateViewModel())
                    } label: {
                        Image("SimpleCalculator")
                            .resizable()
                            .frame(width: 40, height: 40)
                            .padding(.all, 10)
                    }
                }
                VStack(spacing: 0) {
                    HStack(spacing: 0) {
                        AiFeatureView(
                            operatorSymbol: scientificViewModel.lastOperator,
                            input: scientificViewModel.lastVal2.map{String($0)} ?? "",
                            value1: scientificViewModel.lastVal1,
                            explanation: $scientificViewModel.explanationText)
                        .frame(width: geometry.size.width * 0.6, height: geometry.size.height * 0.5)

                        VStack(alignment: .trailing, spacing: 10) {
                            Text(
                                scientificViewModel.buildExpression(
                                value1: scientificViewModel.value1,
                                operator: scientificViewModel.operators,
                                input: scientificViewModel.input))
                                .font(.system(size: 32, weight: .light))
                                .frame(maxWidth: .infinity, alignment: .trailing)

                            Text(scientificViewModel.result)
                                .font(.system(size: 48, weight: .bold))
                                .foregroundColor(.blue)
                                .frame(maxWidth: .infinity, alignment: .trailing)
                                .confettiCannon(
                                    trigger: $scientificViewModel.showConfetti,
                                    colors: [.red, .blue, .green],
                                    repetitions: 3,
                                    repetitionInterval: 0.2)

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
            ["Sin","Cos","Tan"],
            ["!","log","C", "%", "÷"],
            ["xⁿ","7", "8", "9", "x"],
            ["√","4", "5", "6", "-"],
            ["π","1", "2", "3", "+"],
            ["e","0", ".", "⌫", "="]
        ]
        
        return VStack(spacing: 10) {
            ForEach(buttons, id: \.self) { row in
                HStack(spacing: 10) {
                    ForEach(row, id: \.self) { symbol in
                        Button(action: { scientificViewModel.scientificHandleButton(symbol) }) {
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

struct ScientificCalculator_Previews: PreviewProvider {
    static var previews: some View {
        let scientificViewModel: ScientificViewModel = ScientificViewModel()
        ScientificView(scientificViewModel: scientificViewModel)
    }
}

