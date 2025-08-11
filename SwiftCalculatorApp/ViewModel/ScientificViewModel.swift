//
//  ScientificViewModel.swift
//  SwiftCalculatorApp
//
//  Created by Thokozani Mncube on 2025/08/08.
//

import SwiftUI
import ConfettiSwiftUI

class ScientificViewModel: ObservableObject {
    @Published var input: String = ""
    @Published var result: String = ""
    @Published var value1: Double? = nil
    @Published var value2: Double? = nil
    @Published var operators: String? = nil
    @Published var showConfetti = false
    @Published var explanationText: String = "Let me explain...😎"
    @Published var lastVal1: Double? = nil
    @Published var lastVal2: Double? = nil
    @Published var lastOperator: String? = nil
    
    private let scientificCalculatorUseCase = ScientificCalculatorUseCase()
    private let aiApi = AIApi()
    
    func buildExpression(value1: Double?, operator: String?, input: String) -> String {
        var expression = ""
        
        if let v1 = value1 {
            expression += v1.truncatingRemainder(dividingBy: 1) == 0 ? String(Int(v1)) : String(format : "%.2f", v1)
        }
        
        if let op = `operator` {
            expression += "\(op)"
        }
        
        expression += input
        return expression
    }
    
    func scientificHandleButton(_ symbol: String) {
        switch symbol {
        case "=":
            guard
                let op = operators,
                let val1 = value1, !input.isEmpty,
                let val2 = Double(input)
            else {
                result = "Error"
                return
            }
            
            lastOperator = op
            lastVal1 = val1
            lastVal2 = val2
            
            let calculated = scientificCalculatorUseCase.scientificCalculate(value1: val1, value2: val2, sign: op)
            result = calculated
            
            showConfetti = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                self.showConfetti = false
            }
            
           requestAIExplanation(for: op, num1: val1, num2: val2)
            
        case "C":
            input = ""
            result = ""
            value1 = nil
            value2 = nil
            operators = nil
            explanationText = "Waiting for maths"
            
            requestAIExplanation(for: operators ?? "", num1: value1 ?? 0.0, num2: value2 ?? 0.0)
            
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
            
        case "Sin", "Cos", "Tan", "log", "√", "!":
            let numStr = input.isEmpty ? result: input
            if let num = Double(numStr) {
                lastOperator = symbol
                lastVal1 = num
                lastVal2 = 0
                
                let calculated = scientificCalculatorUseCase.scientificCalculate(value1: num, value2: 0, sign: symbol)
                result = calculated
                
                requestAIExplanation(for: symbol, num1: num)
            } else {
                explanationText = "Please enter a number first!"
            }
            
        case "π":
            let num = Double.pi
            result = String(num)
            lastOperator = symbol
            lastVal1 = num
            lastVal2 = 0
            
            requestAIExplanation(for: symbol, num1: num)
            
        case "e":
            let num = M_E
            result = String(num)
            lastOperator = symbol
            lastVal1 = num
            lastVal2 = 0
            
            requestAIExplanation(for: symbol, num1: num)
            
        default:
            input += symbol
        }
    }
    
    func requestAIExplanation(for op: String, num1: Double, num2: Double = 0) {
        let prompt = aiApi.buildExplanationPrompt(using: op, num1: num1, num2: num2)
        
        aiApi.fetchGroqAi(prompt: prompt) { aiResponse in
            DispatchQueue.main.async {
               self.explanationText = aiResponse
            }
        }
    }
}


