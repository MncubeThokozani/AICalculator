//
//  GroqApi.swift
//  SwiftCalculatorApp
//
//  Created by Thokozani Mncube on 2025/08/07.
//

import Foundation

class AIApi{
    private let groqApiKey = ProcessInfo.processInfo.environment["Groq_Api_Key"] ?? ""
    
    func fetchGroqAi(prompt: String, completion: @escaping (String) -> Void) {
        let url = URL(string: "https://api.groq.com/openai/v1/chat/completions")!
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.addValue("Bearer \(groqApiKey)", forHTTPHeaderField: "Authorization")
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let body: [String: Any] = [
            "model": "llama3-70b-8192",
            "messages": [
                ["role": "system","content": "You are a cool cartoon math teacher who explains problems in a cool, fun and simple way. Make use emoji too"],
                ["role": "user", "content": prompt]
            ],
            "temperature": 0.7
        ]
        request.httpBody = try? JSONSerialization.data(withJSONObject: body)
        
        URLSession.shared.dataTask(with: request){ data, _, _ in
            
            guard let data = data,
                  let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
                  let choices = json["choices"] as? [[String: Any]],
                  let message = choices.first?["message"] as? [String: Any],
                  let content = message["content"] as? String else {
                completion("Sorry, I couldn't explain that  right now.")
                return
            }
            completion(content.trimmingCharacters(in: .whitespacesAndNewlines))
        }.resume()
    }

    func buildExplanationPrompt(using operation: String, num1: Double, num2: Double) -> String {
        let symbol: String

        switch operation {
        case "+":
            symbol = "+"
            return "Can you explain \(Int(num1)) \(symbol) \(Int(num2)) to a person?"
            
        case "-":
            symbol = "-"
            return "Can you explain \(Int(num1)) \(symbol) \(Int(num2)) to a person?"
            
        case "x":
            symbol = "*"
            return "Can you explain \(Int(num1)) \(symbol) \(Int(num2)) to a person?"
            
        case "÷":
            symbol = "/"
            return "Can you explain \(Int(num1)) \(symbol) \(Int(num2)) to a person?"
            
        case "%":
            return "Explain what \(num1) out of \(num2) as a percent means."
            
        case "Sin":
            return "What does Sin(\(num1)) mean in trigonometry?"
            
        case "Cos":
            return "What does Cos(\(num1)) mean in trigonometry?"
            
        case "Tan":
            return "What does Tan(\(num1)) mean in trigonometry?"
            
        case "log":
            return "Can you explain what log base 10 of \(num1) means?"
            
        case "√":
            return "Explain how to calculate the square root of \(num1)."
            
        case "!":
            return "Explain what \(Int(num1)) factorial means and how to calculate it."
            
        case "π":
            return "Explain π and the expression π * \(num1)."
            
        case "e":
            return "What is Euler’s number (e ≈ 2.718) and the expression e * \(num1)."
            
        default:
            return "Explain this math."
        }
    }
}
