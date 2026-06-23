import SwiftUI

public struct PropertyOptionsView: View {
    var action: (Int) -> Void
    
    public init(action: @escaping (Int) -> Void) {
        self.action = action
    }
    
    public var body: some View {
        ZStack {
            Color("PastelGrey", bundle: .main)
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                Text("Select your Property Type")
                    .font(.title)
                    .multilineTextAlignment(.center)
                
                OptionCardView(image: Image("singleUnit", bundle: .main), title: "A Single Unit")
                    .onTapGesture {
                        action(1)
                    }
                
                OptionCardView(image: Image("image0", bundle: .main), title: "A Property with multiple Units")
                    .onTapGesture {
                        action(2)
                    }
            }
            .padding()
        }
    }
}

#Preview {
    PropertyOptionsView(action: {_ in})
}
