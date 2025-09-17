import SwiftUI

public struct OnboardingSubView: View {
    var title: String
    var image: Image
    var subTitle: String
    
    public init(title: String,
                image: Image,
                subTitle: String) {
        self.title = title
        self.image = image
        self.subTitle = subTitle
    }
    
    public var body: some View {
        VStack {
            Text(title)
                .font(.title)
                .bold()
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            image
                .resizable()
                .frame(width: 250, height: 250)
            
            Text(subTitle)
                    .multilineTextAlignment(.center)
                    .padding()
        }
        .backgroundColour()
    }
}
