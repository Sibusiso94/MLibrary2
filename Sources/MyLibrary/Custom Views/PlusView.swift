import SwiftUI

public struct PlusView: View {
    var image: Image
    var width: CGFloat
    var height: CGFloat
    var buttonColour: Color
    var action: () -> Void
    
    public init(image: Image = Image(systemName: "plus"),
                width: CGFloat,
                height: CGFloat,
                buttonColour: Color,
                action: @escaping () -> Void) {
        self.image = image
        self.width = width
        self.height = height
        self.buttonColour = buttonColour
        self.action = action
    }
    
    public var body: some View {
        image
            .resizable()
            .frame(width: width, height: height)
            .foregroundStyle(buttonColour)
            .onTapGesture {
                action()
            }
    }
}

#Preview {
    PlusView(image: Image(systemName: "plus"), width: 200, height: 200, buttonColour: .green) {
        //
    }
}
