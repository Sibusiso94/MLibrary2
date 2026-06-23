import SwiftUI

public struct LoadingView: View {
    var title: String
    var width: CGFloat
    var height: CGFloat
    
    public init(title: String,
                width: CGFloat = 120,
                height: CGFloat = 120) {
        self.title = title
        self.width = width
        self.height = height
    }
    
    public var body: some View {
        ZStack {
            VStack {
                ProgressView()
                    .progressViewStyle(CircularProgressViewStyle(tint: .gray))
                    .scaleEffect(2.0)
                    .padding()
                
                if #available(iOS 17.0, *) {
                    Text(title)
                        .foregroundStyle(Color(.black.opacity(0.7)))
                } else {
                    Text(title)
                }
            }
        }
        .frame(width: width, height: height)
        .background(Color(.white))
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }
}

#Preview {
    LoadingView(title: "Processing...")
}
