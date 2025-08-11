//
//  ScientifcCalculatorUseCase.swift
//  SwiftCalculatorApp
//
//  Created by Thokozani Mncube on 2025/08/08.
//
import SwiftUI

enum ScientifcCalculator {
    case Add, Subtract, Multiply, Divide, Percent, Sin, Cos, Tan, Factorial, Exponent, Pi, Euler, Logarithm, SquareRoot
}

class ScientificCalculatorUseCase {
    
    private func degreesToRadians(degree: Double) ->Double {
        return degree * .pi / 180
    }
    
    func scientificCalculate(value1: Double?, value2: Double?, sign: String) -> String {
        guard let val1 = value1, let val2 = value2 else {
            return "Error"
        }
        
        let operation: ScientifcCalculator
        
        switch sign {
        case "+": operation = .Add
        case "-": operation = .Subtract
        case "x": operation = .Multiply
        case "÷": operation = .Divide
        case "%": operation = .Percent
        case "Sin": operation = .Sin
        case "Cos": operation = .Cos
        case "Tan": operation = .Tan
        case "!": operation = .Factorial
        case "xⁿ": operation = .Exponent
        case "π": operation = .Pi
        case "e": operation = .Euler
        case "log": operation = .Logarithm
        case "√": operation = .SquareRoot
        default: return "Error"
        }
        
        let result = evaluate(operator: operation, num1: val1, num2: val2)
        let rounded = round(result * 100) / 100
        return String (format: "%.2f", rounded)
    }
    
    func evaluate(`operator`: ScientifcCalculator, num1: Double, num2: Double) -> Double {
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
            
        case .Sin:
            return sin(degreesToRadians(degree: num1))
            
        case .Cos:
            return cos(degreesToRadians(degree: num1))
            
        case .Tan:
            return tan(degreesToRadians(degree: num1))
            
        case .Factorial:
            guard num1 >= 0, num1 == floor(num1) else {
                return 0.0
            }
            
            var result = 1.0
            for i in 1...Int(num1){
                result *= Double(i)
            }
            return result
            
        case .Exponent:
            return pow(num1, num2)
            
        case .Pi:
            return Double.pi
            
        case .Euler:
            return M_E
            
        case .Logarithm:
            return num1 > 0 ? log10(num1): 0.0
            
        case .SquareRoot:
            return num1 >= 0 ? sqrt(num1) : 0.0
        }
        
    }
    
}


