//
//  String+Ext.swift
//  SocializeMe
//
//  Created by Hunter Freas on 03.10.25.
//

import Foundation

extension String {
    var localized: String {
        return NSLocalizedString(self, comment: "")
    }
}
