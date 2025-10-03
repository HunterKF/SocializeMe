//
//  OnboardingView.swift
//  SocializeMe
//
//  Created by Hunter Freas on 01.10.25.
//

import SwiftUI

struct OnboardingView: View {
    
    @StateObject private var viewModel = OnboardingVM()
    
    var body: some View {
        Form {
            ForEach(viewModel.questions) { question in
                switch question {
                case .goals:
                    goalView
                case .socialActivity:
                    socialActivityView
                }
            }
        }
    }
    
    @ViewBuilder
    private var goalView: some View {
        GenericSectionView(sections: viewModel.goalInputs)
    }
    
    @ViewBuilder
    private var socialActivityView: some View {
        GenericView(inputs: viewModel.socialInputs)
    }
}

#Preview {
    OnboardingView()
}
