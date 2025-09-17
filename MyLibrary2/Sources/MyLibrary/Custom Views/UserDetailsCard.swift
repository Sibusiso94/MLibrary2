import SwiftUI

public struct UserDetailsCard: View {
    var reference: String
    var amount: String
    var date: String
    var isCompletePayment: Bool
    
    public init(reference: String,
                amount: String,
                date: String,
                isCompletePayment: Bool) {
        self.reference = reference
        self.amount = amount
        self.date = date
        self.isCompletePayment = isCompletePayment
    }
    
    public var body: some View {
        HStack() {
            VStack(alignment: .leading) {
                Text(reference)
                    .bold()
                Text("R \(amount)")
                Text(date)
            }
            .padding()
            
            Spacer()
            
            Image(systemName: isCompletePayment ? "checkmark.circle" : "exclamationmark.circle")
                .resizable()
                .frame(width: 50, height: 50)
                .padding(.horizontal)
                .foregroundStyle(isCompletePayment ? Color.green : Color.pink).opacity(0.6)
        }
        .customHorizontalPadding(isButton: false)
    }
}

#Preview {
    UserDetailsCard(reference: "-", amount: "-", date: "-", isCompletePayment: false)
}
