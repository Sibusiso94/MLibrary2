import SwiftUI

public struct DocumentSelectionView: View {
    var image: Image
    var imageWidth: CGFloat
    var imageHeight: CGFloat
    var bankTypes: [String]
    @Binding var selectedBankType: String
    
    public init(image: Image,
         imageWidth: CGFloat = 200,
         imageHeight: CGFloat = 200,
         bankTypes: [String],
         selectedBankType: Binding<String>) {
        self.image = image
        self.imageWidth = imageWidth
        self.imageHeight = imageHeight
        self.bankTypes = bankTypes
        self._selectedBankType = selectedBankType
    }
    
    public var body: some View {
        VStack {
            image
                .resizable()
                .frame(width: imageWidth, height: imageHeight)
                .padding()
            
            Spacer()
                .frame(height: 50)
            HStack {
                Text("Select Bank")
                    .padding()
                    .foregroundStyle(.black.opacity(0.7))
                Spacer()
                
                if #available(iOS 17.0, *) {
                    Picker("Bank Type", selection: $selectedBankType) {
                        ForEach(bankTypes, id: \.self) { bankType in
                            HStack {
                                Text("\(bankType)")
                                    .tag(bankType)
                                    .padding()
                                    .foregroundStyle(Color(.black.opacity(0.7)))
                            }
                        }
                    }
                    .accentColor(Color(.black.opacity(0.7)))
                }
            }
            .customHorizontalPadding(isButton: false)
        }
    }
}

#Preview {
    DocumentSelectionView(image: Image(systemName: "checkmark.circle"), bankTypes: ["!", "1", "2"], selectedBankType: .constant("!"))
}
