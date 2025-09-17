import SwiftUI

struct SwiftUIView: View {
    var body: some View {
        VStack {
            ProgressView()
                .progressViewStyle(CircularProgressViewStyle(tint: .blue))
                .scaleEffect(3)
                .padding(.bottom)
            Text("Processing information...")
                .padding()
        }
    }
}

#Preview {
    SwiftUIView()
}
