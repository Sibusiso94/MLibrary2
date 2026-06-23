import SwiftUI

public struct NumberTextField: ViewModifier {
    public func body(content: Content) -> some View {
        content
            .padding()
            .customHorizontalPadding(isButton: false)
            .keyboardType(.numberPad)
            .foregroundStyle(Color.black)
    }
}

extension View {
    public func numberTextField() -> some View {
        modifier(NumberTextField())
    }
}
