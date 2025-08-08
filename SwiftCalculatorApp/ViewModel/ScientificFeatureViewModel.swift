//
//  ScientificViewModel.swift
//  SwiftCalculatorApp
//
//  Created by Ruan Jansen on 2025/08/08.
//

import SwiftUI

final class ScientificFeatureViewModel: ObservableObject  {
    private var useCase: SomethingUsecase

    public var text: String = ""

    init(useCase: SomethingUsecase) {
        self.useCase = useCase
    }

    func doSomething() {
        text = useCase.getString()
    }
}


class SomethingUsecase {

    let repository: RepositoryProtocol

    init(repository: RepositoryProtocol) {
        self.repository = repository
    }

    func getString() -> String {
        return repository.readSomething()
    }
}

protocol RepositoryProtocol {
    func readSomething() -> String
}

class SomethingRepository: RepositoryProtocol {
    func readSomething() -> String {
        return "Hello, World!"
    }
}

class SomethingElseRepository: RepositoryProtocol {
    func readSomething() -> String {
        return "Hello, TK's World!"
    }
}
