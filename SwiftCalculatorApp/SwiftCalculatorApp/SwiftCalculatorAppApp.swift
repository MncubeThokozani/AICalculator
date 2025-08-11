//
//  SwiftCalculatorAppApp.swift
//  SwiftCalculatorApp
//
//  Created by Thokozani Mncube on 2025/08/07.
//

import SwiftUI

@main
struct SwiftCalculatorAppApp: App {
    let dependencyContainer = DependencyContainer.shared
    
    var body: some Scene {
        WindowGroup {
            dependencyContainer.simpleCalculatorContainer.view
        }
    }
}

final class DependencyContainer {
    static let shared = DependencyContainer()
    
    private init() {}
    
    public var simpleCalculatorContainer: ViewProvider {
        SimpleCalculatorDependencyContainer()
    }
    
    public var scientificCalculatorContainer: ViewProvider {
        ScientificDependencyContainer()
    }
}

protocol ViewProvider {
    var view: AnyView { get }
}

final class ScientificDependencyContainer: ViewProvider {
    public var view: AnyView {
        return AnyView(scientificView)
    }
    
    public var scientificView: some View {
        ScientificView(scientificViewModel: scientificViewModel)
    }
    
    public var scientificViewModel: ScientificViewModel {
        ScientificViewModel()
    }
    
    public var scientificCalculateUseCase: ScientificCalculatorUseCase {
        ScientificCalculatorUseCase()
    }
}

final class SimpleCalculatorDependencyContainer: ViewProvider {
    
    public var view: AnyView {
        return AnyView(simpleCalculatorView)
    }
    
    public var simpleCalculatorView: SimpleCalculatorView {
        SimpleCalculatorView(calculateViewModel: calculateViewModel)
    }
    
    public var calculateViewModel: CalculateViewModel {
        CalculateViewModel()
    }
    
    public var calculateUseCase: CalculateUseCase {
        CalculateUseCase()
    }
}
