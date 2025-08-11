//
//  CalculateUseCase.swift
//  SwiftCalculatorApp
//
//  Created by Thokozani Mncube on 2025/08/08.
//
import SwiftUI

enum Calculate {
    case Add, Subtract, Multiply, Divide, Percent
}

class CalculateUseCase {
    
    func calculate(value1: Double?, value2: Double?, sign: String) -> String {
        guard let val1 = value1, let val2 = value2 else {
            return "Error"
        }
        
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
        let rounded = round(result * 100) / 100
        return String (format: "%.2f", rounded)
    }
    
    func evaluate(`operator`: Calculate, num1: Double, num2: Double) -> Double {
        switch `operator` {
        case .Add:
            return num1 + num2
            
        case .Subtract:
            return num1 - num2
            
        case .Multiply:
            return num1 * num2
            
        case .Divide:
            return num2 != 0 ? num1 / num2 : 0.0
            
        case .Percent:
            return (num1 / num2) * 100
            
        }
        
    }
    
}
