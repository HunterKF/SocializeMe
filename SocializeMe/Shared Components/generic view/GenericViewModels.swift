//
//  InputSection.swift
//  SocializeMe
//
//  Created by Hunter Freas on 03.10.25.
//

import Foundation
import SwiftUI

// MARK: - Input section struct

/// A section containing a group of related input items with a title and optional description.
///
/// Use `InputSection` to organize multiple input items under a common heading, making forms
/// more readable and structured.
///
/// Example:
/// ```swift
/// InputSection(
///     id: "profile-section",
///     title: "Profile Information",
///     description: "Tell us about yourself",
///     items: [nameInput, emailInput, bioInput]
/// )
/// ```

struct InputSection: Identifiable {
    let id: String
    let title: String
    let description: String?
    let items: [InputItem]
}
// MARK: - Single input item struct

/// A single input field wrapper that can represent any type of form input.
///
/// `InputItem` serves as a type-erased container for different input types, allowing
/// heterogeneous collections of inputs while maintaining stable identity for SwiftUI.
///
/// The `id` must be unique and stable to prevent view recreation issues.
///
/// Example:
/// ```swift
/// InputItem(
///     id: "email-field",
///     type: .base(.textField(
///         title: "Email",
///         value: $email
///     ))
/// )
/// ```

struct InputItem: Identifiable {
    let id: String
    let type: InputType
    init(id: String, type: InputType) {
            self.id = id
            self.type = type
        }
}

struct InputSelectable: Codable, Hashable {
    var id: UUID = UUID()
    var label: String
}
// MARK: - Input types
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
    case singleSelect(title: String, description: String? = nil, selection: Binding<InputSelectable?>, options: [InputSelectable])
    case multiSelect(title: String, description: String? = nil, selection: Binding<Set<InputSelectable>>, options: [InputSelectable])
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

