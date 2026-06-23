import SwiftUI

public struct UpdateTennantTopCardView: View {
    var unitNumber: String
    var name: String
    var surname: String
    var balance: String
    var amountDue: String
    var unitColour: Color
    var isOccupied: Bool
    
    public init(unitNumber: String,
                name: String = "",
                surname: String = "",
                balance: String = "",
                amountDue: String = "",
                unitColour: Color = Color.green.opacity(0.7),
                isOccupied: Bool = false) {
        self.unitNumber = unitNumber
        self.name = name
        self.surname = surname
        self.balance = balance
        self.amountDue = amountDue
        self.unitColour = unitColour
        self.isOccupied = isOccupied
    }
    
    public var body: some View {
        HStack {
            Image(systemName: "\(unitNumber).square")
                .resizable()
                .frame(width: 100, height: 100, alignment: .leading)
                .padding()
                .foregroundStyle(unitColour)
            
            Spacer()
                .frame(width: 16)
            
            if isOccupied {
                VStack(alignment: .leading) {
                    Text("\(name) \(surname)")
                    HStack {
                        Text("Balance:")
                        Text("\(balance)")
                    }
                    
                    HStack {
                        Text("Amount Due:")
                        Text("\(amountDue)")
                    }
                }
                .foregroundStyle(Color.black.opacity(0.7))
            } else {
                Text("This unit is not occupied.")
                    .foregroundStyle(Color.black.opacity(0.7))
            }
            Spacer()
        }
        .background {
            Color.white
        }
        .frame(maxWidth: .infinity)
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }
}

#Preview {
    UpdateTennantTopCardView(unitNumber: "1", name: "John", surname: "Doe", balance: "0.0", amountDue: "0.0", isOccupied: true)
}
