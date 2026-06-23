import SwiftUI

public struct OptionCardView: View {
    var image: Image
    var title: String
    var width: CGFloat
    var height: CGFloat
    
    public init(image: Image,
         title: String,
         width: CGFloat = 150,
         height: CGFloat = 150) {
        self.image = image
        self.title = title
        self.width = width
        self.height = height
    }
    
    public var body: some View {
        VStack(alignment: .center) {
            image
                .resizable()
                .frame(width: width, height: height)
                .padding()
            
            Text(title)
                .foregroundStyle(Color.black.opacity(0.7))
                .padding(.bottom)
        }
        .frame(maxWidth: .infinity)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }
}
