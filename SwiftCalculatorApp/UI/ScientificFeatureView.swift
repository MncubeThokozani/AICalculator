//
//  ScientificUI.swift
//  SwiftCalculatorApp
//
//  Created by Thokozani Mncube on 2025/08/07.
//

import SwiftUI
import Foundation
import ConfettiSwiftUI

struct ScientificFeatureView: View {
    @StateObject private var viewModel: ScientificFeatureViewModel

    init(viewModel: ScientificFeatureViewModel) {
        self._viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        VStack {
            Text(viewModel.text)

            Button {
                viewModel.doSomething()
            } label: {
                Text("Fetch text!")
            }
        }
    }
}


