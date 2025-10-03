//
//  GenericView.swift
//  SocializeMe
//
//  Created by Hunter Freas on 01.10.25.
//

import SwiftUI

struct GenericSectionView: View {
    
    let sections: [InputSection]
    
    var body: some View {
        ForEach(sections) { section in
            Section(content: {
                GenericView(inputs: section.items)
            }, header: {
                Text(section.title)
            })
        }
    }
}

struct GenericView: View {
    
    let inputs: [InputItem]
    
    var body: some View {
        Section {
            VStack(spacing: 20) {
                ForEach(inputs, id: \.id) { inputItem in
                    switch inputItem.type  {
                    case .base(let input):
                        BaseInputView(baseInput: input)
                    default:
                        Text("Not implemented yet.")
                    }
                }
            }
        }
    }
}

private struct BaseInputView: View {
    let baseInput: BaseInputType
    var body: some View {
        switch baseInput {
        case .singleSelect(let title, let description, let selection, let options):
            SingleSelect(title: title, description: description, selection: selection, options: options)
        case .multiSelect(let title, let description, let selection, let options):
            MultiSelect(title: title, description: description, selection: selection, options: options)
        case .textField(let title, let description, let value):
            TextFieldInput(title: title, description: description, value: value)
        }
    }
}

private struct SingleSelect: View {
    
    let title: String
    let description: String?
    @Binding var selection: InputSelectable?
    let options: [InputSelectable]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.headline)
            if let description = description {
                Text(description)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            ForEach(options, id: \.label) { option in
                let isSelected = selection?.label == option.label
                SelectionItem(label: option.label, isSelected: isSelected)
                    .onTapGesture {
                        selection = option
                    }
                    .clipShape(.capsule)
            }
        }
    }
}

private struct MultiSelect: View {
    let title: String
    let description: String?
    @Binding var selection: Set<InputSelectable>
    let options: [InputSelectable]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.headline)
            if let description = description {
                Text(description)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            ForEach(options, id: \.label) { option in
                let isSelected = selection.contains(where: { $0.label == option.label })
                SelectionItem(label: option.label, isSelected: isSelected)
                    .onTapGesture {
                        if let existing = selection.first(where: { $0.label == option.label }) {
                            selection.remove(existing)
                        } else {
                            selection.insert(option)
                        }
                    }
                    .clipShape(.capsule)
            }
        }
    }
}

private struct SliderInput: View {
    let title: String
    let description: String?
    let range: ClosedRange<Int>
    let step: Int
    @Binding var value: Int
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.headline)
            if let description = description {
                Text(description)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            HStack {
                Text("\(range.lowerBound)")
                Slider(value: Binding(
                    get: { Double(value) },
                    set: { value = Int($0) }
                ), in: Double(range.lowerBound)...Double(range.upperBound), step: Double(step))
                Text("\(range.upperBound)")
            }
            Text("Selected: \(value)")
                .font(.caption)
                .foregroundColor(.secondary)
        }
    }
}

private struct TextFieldInput: View {
    let title: String
    let description: String?
    @Binding var value: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.headline)
            if let description = description {
                Text(description)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            TextField(title, text: $value)
                .textFieldStyle(.roundedBorder)
        }
    }
}

private struct SelectionItem: View {
    let label: String
    let isSelected: Bool
    
    var body: some View {
        HStack {
            Text(label)
            Spacer()
            if isSelected {
                Image(systemName: "checkmark")
            }
        }
        .padding()
//        .background(isSelected ? Color.blue.opacity(0.1) : Color.gray.opacity(0.1))
    }
}

//#Preview {
//    @Previewable @State var selectedOption: InputOption? = nil
//    @Previewable @State var textValue: String = ""
//    
//    GenericView(inputs: [
//        InputItem(id: "preview-select", type: .singleSelect(
//            title: "Choose an option",
//            description: "Select one",
//            selection: $selectedOption,
//            options: [
//                InputOption(label: "Option 1"),
//                InputOption(label: "Option 2"),
//                InputOption(label: "Option 3")
//            ]
//        )),
//        InputItem(id: "preview-text", type: .textField(
//            title: "Enter text",
//            description: "Type something",
//            value: $textValue
//        ))
//    ])
//}
