//
//  OnboardingVM.swift
//  SocializeMe
//
//  Created by Hunter Freas on 30.09.25.
//

import Foundation
internal import Combine
import SwiftUI

final class OnboardingVM: ObservableObject {
    @Published var loading: Bool = false
    @Published var error: Bool = false
    
    @Published var selectedGoals: Set<InputSelectable> = []
    @Published var goalFurtherDetails: String = ""
    
    @Published var selectedSocialActivities: InputSelectable?
    @Published var socialActivityFurtherDetails: String = ""
    
    let questions = QuestionType.allCases
    @Published var currentQuestion: QuestionType = .goals
    
    var totalProgress: Double {
        Double(questions.count)
    }
    
    var progress: Double {
        guard let idx = questions.firstIndex(of: currentQuestion) else { return 0 }
        return Double(idx + 1)
    }
    
    var isFirstQuestion: Bool {
        return currentQuestion == questions.first
    }
    
    var isLastQuestion: Bool {
        return currentQuestion == questions.last
    }
    
    var goalInputs: [InputSection] {
        [
            InputSection(id: "goal-section-selection", title: "Goals", description: nil, items: [
                InputItem(id: "goals-select", type: .base(.multiSelect(
                    title: "Goals",
                    description: nil,
                    selection: Binding(
                        get: { self.selectedGoals },
                        set: { self.selectedGoals = $0 }
                    ),
                    options: GoalOptions.allCases.map { $0.toInputOption() }
                )))
            ]),
            InputSection(id: "goal-section-additional-info", title: "Further details", description: nil, items: [
                InputItem(id: "goals-text", type: .base(.textField(
                    title: "More goals",
                    description: nil,
                    value: Binding(
                        get: { self.goalFurtherDetails },
                        set: { self.goalFurtherDetails = $0 }
                    )
                )))
            ])
        ]
    }
    
    var socialInputs: [InputItem] {
        [
            InputItem(id: "social-select", type: .base(.singleSelect(
                title: "Social Activity",
                description: "Where do you socialize the most?",
                selection: Binding(
                    get: { self.selectedSocialActivities },
                    set: { self.selectedSocialActivities = $0 }
                ),
                options: SocialActivityOptions.allCases.map { $0.toInputOption() }
            ))),
            InputItem(id: "social-text", type: .base(.textField(
                title: "More details",
                description: nil,
                value: Binding(
                    get: { self.socialActivityFurtherDetails },
                    set: { self.socialActivityFurtherDetails = $0 }
                )
            )))
        ]
    }
    
    func navigateForward() {
        guard let index = questions.firstIndex(of: currentQuestion), index < questions.count - 1 else { return }
        let nextQuestion = questions[index.advanced(by: 1)]
        currentQuestion = nextQuestion
    }
    
    func navigateBackward() {
        guard let index = questions.firstIndex(of: currentQuestion), index > 0 else { return }
        
        let previousQuestion = questions[index.advanced(by: -1)]
        currentQuestion = previousQuestion
    }
}
