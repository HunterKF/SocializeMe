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
            ProgressView(value: viewModel.progress, total: viewModel.totalProgress)
                .progressViewStyle(LinearProgressViewStyle(tint: Color.blue))
            switch viewModel.currentQuestion {
            case .goals:
                goalView
            case .socialActivity:
                socialActivityView
            default:
                Text("Not implemented")
            }
        }
        .toolbar {
            ToolbarItem(placement: .bottomBar) {
                HStack {
                    if !viewModel.isFirstQuestion {
                        Button("Back") {
                            viewModel.navigateBackward()
                        }
                    }
                    
                    Spacer()
                    Button(viewModel.isLastQuestion ? "Finish" : "Next") {
                        viewModel.isLastQuestion ? print("Finished") : viewModel.navigateForward()
                    }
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
