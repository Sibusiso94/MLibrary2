import SwiftUI

public struct CustomButtonHorizontalAlignment: ViewModifier {
    var isButton: Bool
    var buttonColour: Color
    
    public func body(content: Content) -> some View {
        content
            .frame(maxWidth: .infinity)
            .background {
                isButton ? buttonColour : Color.white
            }
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .padding(.horizontal)
    }
}

extension View {
    public func customHorizontalPadding(isButton: Bool, buttonColour: Color = Color.white) -> some View {
        modifier(CustomButtonHorizontalAlignment(isButton: isButton, buttonColour: buttonColour))
    }
}
