//
//  OnboardingModels.swift
//  SocializeMe
//
//  Created by Hunter Freas on 30.09.25.
//

import Foundation
import SwiftUI

enum QuestionTypes: Hashable, CaseIterable, Identifiable {
    case goals
    case socialActivity
    // TODO: Implement steps
    var id: String {
        switch self {
        case .goals: return "goals"
        case .socialActivity: return "socialActivity"
        }
    }
}

//struct AnswerOption: Identifiable, Hashable, Codable {
//    var id: UUID = UUID()
//    let value: AnswerValue
//    let optionType: OptionType
//}

enum AnswerValue: Equatable, Hashable, Codable {
    case text(String)
    case number(Int)
}

// MARK: - Answer option types
enum GoalOptions: String, Codable, CaseIterable, Hashable {
    // goals
    case goalSmallTalk
    case goalMakeCasualFriends
    case goalImproveCurrentFriendships
    case goalImproveAssertiveness
    
    func toInputOption() -> InputOption {
        return InputOption(label: self.rawValue)
    }
}

enum SocialActivityOptions: String, Codable, CaseIterable, Hashable {
    case socialActivityFrequency
    case socialActivityColleagues
    case socialActivitySchoolFriends
    case socialActivityMeetup
    case socialActivityChurch
    case socialActivityLocalClub
    case socialActivityOnlineCommunity
    
    func toInputOption() -> InputOption {
        return InputOption(label: self.rawValue)
    }
}
// MARK: - Input
struct InputSection: Identifiable {
    let id: String
    let title: String
    let description: String?
    let items: [InputItem]
}

struct InputItem: Identifiable {
    let id: String
    let type: InputType
    init(id: String, type: InputType) {
            self.id = id
            self.type = type
        }
}

enum InputType {
    case nonMutable(NonMutableInputType)
    case base(BaseInputType)
    case extended(ExtendedInputType)
    case custom(CustomInputType)
}

// MARK: - Non mutable input types
enum NonMutableInputType {
    case text(value: String)
    case number(value: Int)
    case date(value: Date)
}

// MARK: - Base Input Types (Your core types)
enum BaseInputType {
    case singleSelect(title: String, description: String? = nil, selection: Binding<InputOption?>, options: [InputOption])
    case multiSelect(title: String, description: String? = nil, selection: Binding<Set<InputOption>>, options: [InputOption])
    case textField(title: String, description: String? = nil, value: Binding<String>)
}

// MARK: - Extended Input Types (Optional advanced types)
enum ExtendedInputType {
    case slider(title: String, description: String? = nil, range: ClosedRange<Int>, step: Int = 1, value: Binding<Int>)
    case datePicker(title: String, description: String? = nil, selection: Binding<Date>)
    case toggle(title: String, description: String? = nil, isOn: Binding<Bool>)
}

// MARK: - Custom Input Types (Your app-specific types)
enum CustomInputType {
    case rating(title: String, description: String? = nil, rating: Binding<Int>, maxRating: Int = 5)
    case colorPicker(title: String, description: String? = nil, color: Binding<Color>)
}

struct InputOption: Codable, Hashable {
    var id: UUID = UUID()
    var label: String
}
