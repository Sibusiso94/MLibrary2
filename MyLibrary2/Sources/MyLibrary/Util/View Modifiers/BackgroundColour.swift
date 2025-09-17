import SwiftUI

public struct CustomBackgroundColour: ViewModifier {
    public func body(content: Content) -> some View {
        content
            .background(Color("PastelGrey"))
            .ignoresSafeArea()
    }
}

extension View {
    public func backgroundColour() -> some View {
        modifier(CustomBackgroundColour())
    }
}
