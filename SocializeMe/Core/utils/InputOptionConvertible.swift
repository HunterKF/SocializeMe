//
//  InputOptionConvertible.swift
//  SocializeMe
//
//  Created by Hunter Freas on 03.10.25.
//


protocol InputOptionConvertible: RawRepresentable where RawValue == String {
    /// Converts the enum case to an InputSelectable instance.
    func toInputOption() -> InputSelectable
}

extension InputOptionConvertible {
    /// Default implementation that converts the raw value to an InputSelectable label.
    ///
    /// This implementation is automatically available to all conforming enums.
    func toInputOption() -> InputSelectable {
        return InputSelectable(label: self.rawValue.localized)
    }
}
