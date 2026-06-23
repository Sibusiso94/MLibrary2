import SwiftUI

public struct CardView: View {
    var title: String
    var image: Image
    var geometry: GeometryProxy
    var action: () -> Void
    
    public init(title: String,
                image: Image,
                geometry: GeometryProxy,
                action: @escaping () -> Void) {
        self.title = title
        self.image = image
        self.geometry = geometry
        self.action = action
    }
    
    public var body: some View {
        VStack(alignment: .center) {
            image
                .resizable()
                .frame(width: 100, height: 100)
            
            Text(title)
                .foregroundStyle(Color.black.opacity(0.7))
                .padding()
        }
        .frame(maxWidth: .infinity)
        .frame(height: geometry.size.height / 2.5)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .onTapGesture {
            action()
        }
    }
}
