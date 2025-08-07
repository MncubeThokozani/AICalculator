//
//  ContentView.swift
//  SwiftCalculatorApp
//
//  Created by Thokozani Mncube on 2025/08/07.
//

import SwiftUI
import Foundation
import ConfettiSwiftUI


enum Calculate {
    case Add, Subtract, Multiply, Divide, Percent
}

func evaluate(`operator`: Calculate, num1: Double, num2: Double) -> Double {
    switch `operator` {
    case .Add: return num1 + num2
    case .Subtract: return num1 - num2
    case .Multiply: return num1 * num2
    case .Divide: return num2 != 0 ? num1 / num2 : 0.0
    case .Percent: return (num1 / num2) * 100
    }
}

func calculate(value1: Double?, value2: Double?, sign: String) -> String {
    guard let val1 = value1, let val2 = value2 else { return "Error" }

    let operation: Calculate
    switch sign {
    case "+": operation = .Add
    case "-": operation = .Subtract
    case "x": operation = .Multiply
    case "÷": operation = .Divide
    case "%": operation = .Percent
    default: return "Error"
    }

    let result = evaluate(operator: operation, num1: val1, num2: val2)
    return result.truncatingRemainder(dividingBy: 1) == 0 ? String(Int(result)) : String(result)
}

func buildExpression(value1: Double?, operator: String?, input: String) -> String {
    var result = ""
    if let v1 = value1 {
        result += v1.truncatingRemainder(dividingBy: 1) == 0 ? String(Int(v1)) : String(v1)
    }
    if let op = `operator` { result += op }
    result += input
    return result
}


struct ContentView: View {
    @State private var input = ""
    @State private var result = ""
    @State private var value1: Double? = nil
    @State private var value2: Double? = nil
    @State private var operators: String? = nil
    @State private var showConfetti = false
    @State private var explanationText: String = "Let me explain...😎"
    @State private var lastVal1: Double? = nil
    @State private var lastVal2: Double? = nil
    @State private var lastOperator: String? = nil
    
    var body: some View {
        GeometryReader { geometry in
            VStack(spacing: 0) {
                HStack(spacing: 0) {
                    VStack(alignment: .trailing, spacing: 10) {
                        Text(buildExpression(value1: value1, operator: operators, input: input))
                            .font(.system(size: 32, weight: .light))
                            .frame(maxWidth: .infinity, alignment: .trailing)
                        
                        Text(result)
                            .font(.system(size: 48, weight: .bold))
                            .foregroundColor(.blue)
                            .frame(maxWidth: .infinity, alignment: .trailing)
                            .confettiCannon(trigger: $showConfetti, colors: [.red, .blue, .green], repetitions: 3, repetitionInterval: 0.2)
                        Spacer()
                    }
                    .padding()
                    .frame(width: geometry.size.width * 0.5, height: geometry.size.height * 0.5)
                }
                
                calculatorButtons
                    .frame(height: geometry.size.height * 0.5)
                    .padding()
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
        
        return VStack(spacing: 12) {
            ForEach(buttons, id: \.self) { row in
                HStack(spacing: 12) {
                    ForEach(row, id: \.self) { symbol in
                        Button(action: { handleButtonPress(symbol) }) {
                            Text(symbol)
                                .font(.system(size: 24))
                                .frame(maxWidth: .infinity, minHeight: 60)
                                .background(Color.gray.opacity(0.1))
                                .cornerRadius(8)
                        }
                    }
                }
            }
        }
    }
    
    
    private func handleButtonPress(_ symbol: String) {
        switch symbol {
        case "=":
            guard let op = operators, let val1 = value1, !input.isEmpty,
                  let val2 = Double(input) else {
                result = "Error"
                return
            }
            
            lastOperator = op
            lastVal1 = val1
            lastVal2 = val2
            
            let calculated = calculate(value1: val1, value2: val2, sign: op)
            result = calculated
            
            value1 = Double(calculated)
            input = ""
            operators = nil
            
            showConfetti = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                showConfetti = false
            }
            
            
            
        case "C":
            input = ""
            result = ""
            value1 = nil
            value2 = nil
            operators = nil
            
            
        case "⌫":
            if !input.isEmpty {
                input.removeLast()
            }
            
        case "+", "-", "x", "÷", "%":
            if !input.isEmpty {
                value1 = Double(input)
                operators = symbol
                input = ""
            } else if !result.isEmpty {
                value1 = Double(result)
                operators = symbol
                input = ""
            }
            
        default:
            input += symbol
        }
    }
    
}

