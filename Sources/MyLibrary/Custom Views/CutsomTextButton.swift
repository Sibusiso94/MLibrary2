import SwiftUI

public struct CustomTextButton: View {
    var title: String
    var action: () -> Void
    
    public init(title: String, action: @escaping () -> Void) {
        self.title = title
        self.action = action
    }
    
    public var body: some View {
        Button {
            action()
        } label: {
            Text(title)
                .foregroundStyle(Color.black.opacity(0.6))
                .padding()
        }
        .customHorizontalPadding(isButton: true)
    }
}

#Preview {
    CustomTextButton(title: "", action: {})
}
