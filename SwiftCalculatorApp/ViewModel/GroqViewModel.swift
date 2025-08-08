//
//  GroqViewModel.swift
//  SwiftCalculatorApp
//
//  Created by Thokozani Mncube on 2025/08/08.
//

import SwiftUI

class GroqViewModel {
    
    private let groqApi = GroqApi()
    var explanationText: String = ""
    
    func requestAIExplanation(for op: String, num1: Double, num2: Double = 0, explanationText: String) {
        let prompt = groqApi.buildExplanationPrompt(using: op, num1: num1, num2: num2)
        
        groqApi.fetchGroqAi(prompt: prompt) { aiResponse in
            DispatchQueue.main.async {
                self.explanationText = aiResponse
            }
        }
    }
}
