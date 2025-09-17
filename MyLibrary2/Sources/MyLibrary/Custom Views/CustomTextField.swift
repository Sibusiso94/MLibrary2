import SwiftUI

public struct CustomTextField: View {
    @Binding var text: String
    var placeHolderText: String
    var texFieldHeight: CGFloat
    var axis: Axis
    
    public init(text: Binding<String>, 
                placeHolderText: String,
                texFieldHeight: CGFloat = 22,
                axis: Axis = .horizontal) {
        self._text = text
        self.placeHolderText = placeHolderText
        self.texFieldHeight = texFieldHeight
        self.axis = axis
    }
    
    public var body: some View {
        TextField(placeHolderText, text: $text, axis: axis)
            .frame(height: texFieldHeight)
            .padding()
            .customHorizontalPadding(isButton: false)
    }
}

#Preview {
    CustomTextField(text: .constant(""), placeHolderText: ":)", texFieldHeight: 22)
}
