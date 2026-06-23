import SwiftUI

public struct ErrorMessageView: View {
    var errorMessage: String
    
    public init(errorMessage: String) {
        self.errorMessage = errorMessage
    }
    
    public var body: some View {
        HStack {
            Image(systemName: "exclamationmark.circle")
            Text(errorMessage)
                .font(.system(size: 15))
        }
        .foregroundStyle(.pink)
        .opacity(0.7)
        .padding(.horizontal)
    }
}

#Preview {
    ErrorMessageView(errorMessage: "ErrorMessage.numberOfUnitsError")
}
