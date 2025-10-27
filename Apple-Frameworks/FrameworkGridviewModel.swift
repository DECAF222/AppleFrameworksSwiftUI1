//
//  FrameworkGridviewModel.swift
//  Apple-Frameworks
//
//  Created by Nitish M on 24/10/25.
//

import SwiftUI
internal import Combine

final class FrameworkGridviewModel: ObservableObject {
    var selectedFramework: Framework? {
        didSet {
            isShowingDetailedView = true
        }
    }
    @Published var isShowingDetailedView = false
}

    
