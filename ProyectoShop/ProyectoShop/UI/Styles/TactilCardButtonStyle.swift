//
//  TactilCardButtonStyle.swift
//  ProyectoShop
//
//  Created by user301697 on 12/14/26.
//

import SwiftUI
struct TactilCardButtonStyle: ButtonStyle {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed && !reduceMotion ? 0.80: 1.0)
            .opacity(configuration.isPressed ? 0.80 : 1.0)
            .animation(.snappy(duration: 0.22, extraBounce: 0.1), value: configuration.isPressed)
            .sensoryFeedback(.selection, trigger: configuration.isPressed) { _, isPressed in
                isPressed
            }
    }
}
