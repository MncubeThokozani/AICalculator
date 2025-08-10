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
            dependencyContainer.aiFeatureDependencyContainer.view
        }
    }
}

final class DependencyContainer {
    static let shared = DependencyContainer()
    // this is a singleton 

    private init() {}

    public var scientificDependencyContainer: ViewProvider {
        ScientificDependencyContainer()
    }

    public var aiFeatureDependencyContainer: ViewProvider {
        AIFeatureDependencyContainer()
    }
}

protocol ViewProvider {
    var view: AnyView { get }
}

final class ScientificDependencyContainer: ViewProvider {
    public var view: AnyView {
        return AnyView(scientificFeatureView)
    }

    public var scientificFeatureView: some View {
        ScientificFeatureView(viewModel: scientificFeatureViewModel)
    }

    public var scientificFeatureViewModel: ScientificFeatureViewModel {
        ScientificFeatureViewModel(useCase: somethingUsecase)
    }

    public var somethingUsecase: SomethingUsecase {
        SomethingUsecase(repository: somethingElseRepository)
    }

    public var somethingRepository: SomethingRepository {
        SomethingRepository()
    }

    public var somethingElseRepository: SomethingElseRepository {
        SomethingElseRepository()
    }
}

final class AIFeatureDependencyContainer: ViewProvider {
    var view: AnyView {
        return AnyView(scientificFeatureView)
    }

    public var scientificFeatureView: some View {
        ScientificFeatureView(viewModel: scientificFeatureViewModel)
    }

    public var scientificFeatureViewModel: ScientificFeatureViewModel {
        ScientificFeatureViewModel(useCase: somethingUsecase)
    }

    public var somethingUsecase: SomethingUsecase {
        SomethingUsecase(repository: somethingElseRepository)
    }

    public var somethingRepository: SomethingRepository {
        SomethingRepository()
    }

    public var somethingElseRepository: SomethingElseRepository {
        SomethingElseRepository()
    }
}
