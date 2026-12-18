//
//  AppTypography.swift
//  ProyectoShop
//
//  Created by user301697 on 9/20/26.
//

import SwiftUI

public enum SwitzerToken {
    static let extraLight = "Switzer-ExtraLight"
    static let light = "Switzer-Light"
    static let bold = "Switzer-Bold"
    static let semiBold = "Switzer-Semibold"
    static let regular = "Switzer-Regular"
    static let medium = "Switzer-Medium"
    static let black = "Switzer-Black"
}

struct AppTypography {
    static let body: Font = .custom(SwitzerToken.regular, size: 16, relativeTo: .body)
    static let title: Font = .custom(SwitzerToken.semiBold, size: 28, relativeTo: .title)
    static let title2: Font = .custom(SwitzerToken.bold, size: 20, relativeTo: .title2)
    static let headline: Font = .custom(SwitzerToken.bold, size: 18, relativeTo: .headline)
    static let largeTitle: Font = .custom(SwitzerToken.black, size: 40, relativeTo: .largeTitle)
    static let largeDisplay: Font = .custom(SwitzerToken.extraLight, size: 72, relativeTo: .largeTitle)
}
