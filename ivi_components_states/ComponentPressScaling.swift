//
//  ComponentPressScaling.swift
//  ivi_components_states
//

import SwiftUI

enum ComponentPressScaling {
    static let pressedScale: CGFloat = 0.92
    static let spring = Animation.spring(response: 0.3, dampingFraction: 0.7)
}

/// Scales the label to `pressedScale` while pressed; returns to 100% with a spring when released.
struct ComponentPressScalingButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? ComponentPressScaling.pressedScale : 1)
            .animation(ComponentPressScaling.spring, value: configuration.isPressed)
            .sensoryFeedback(.impact(weight: .light), trigger: configuration.isPressed) { wasPressed, isPressed in
                isPressed && !wasPressed
            }
    }
}
