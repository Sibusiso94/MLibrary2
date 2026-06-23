import SwiftUI

extension View {
    public func validate(_ flag: @escaping () -> Bool) -> some View {
        self
            .modifier(ValidationModifier(validation: flag))
    }
}

extension TextField {
    public func validate(_ flag: @escaping () -> Bool) -> some View {
        self
            .modifier(ValidationModifier(validation: flag))
    }
}

extension SecureField {
    public func validate(_ flag: @escaping () -> Bool) -> some View {
        self
            .modifier(ValidationModifier(validation: flag))
    }
}
