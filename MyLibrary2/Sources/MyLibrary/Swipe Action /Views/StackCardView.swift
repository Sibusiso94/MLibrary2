import SwiftUI

public struct StackCardView: View {
    var image: Image
    var imageColour: Color
    var unitNumber: String
    @Binding var numberOfBedrooms: Int
    @Binding var numberOfBathrooms: Int
    @Binding var isAvailable: Bool
    var buttonColour: Color
    var actionOption1: () -> Void
    var actionOption2: () -> Void
    
    public init(image: Image = Image(systemName: "house.lodge"),
                imageColour: Color = Color.mint,
                unitNumber: String,
                numberOfBedrooms: Binding<Int>,
                numberOfBathrooms: Binding<Int>,
                isAvailable: Binding<Bool>,
                buttonColour: Color = Color.white,
                actionOption1: @escaping () -> Void = {},
                actionOption2: @escaping () -> Void = {}) {
        self.image = image
        self.imageColour = imageColour
        self.unitNumber = unitNumber
        self._numberOfBedrooms = numberOfBedrooms
        self._numberOfBathrooms = numberOfBathrooms
        self._isAvailable = isAvailable
        self.buttonColour = buttonColour
        self.actionOption1 = actionOption1
        self.actionOption2 = actionOption2
    }
    
    public var body: some View {
        ZStack {
            Color(.white)
            
            VStack {
                image
                    .resizable()
                    .frame(width: 50, height: 50)
                    .foregroundStyle(imageColour)
                
                StackCardPickerView(title: "Number of Bedrooms", selectedNumber: $numberOfBedrooms)
                StackCardPickerView(title: "Number of Bathrooms", selectedNumber: $numberOfBathrooms)
                
                Toggle(isOn: $isAvailable) {
                    Text("Is the unit available")
                }
                .padding()
                
                Button {
                    actionOption1()
                } label: {
                    Text("Add property")
                        .padding()
                }
                .customHorizontalPadding(isButton: true, buttonColour: buttonColour)
            }
            .foregroundStyle(.black)
        }
    }
}

#Preview {
    StackCardView(image: Image(systemName: "1.square"),
                  imageColour: Color.mint,
                  unitNumber: "0",
                  numberOfBedrooms: .constant(0),
                  numberOfBathrooms: .constant(0),
                  isAvailable: .constant(false))
}

public struct StackCardPickerView: View {
    private let numbers = Array(0...10)
    var title: String
    @Binding var selectedNumber: Int
    
    public init(title: String,
                selectedNumber: Binding<Int>) {
        self.title = title
        self._selectedNumber = selectedNumber
    }
    
    public var body: some View {
        HStack {
            Text("\(title):")
            
            Picker(title, selection: $selectedNumber) {
                ForEach(numbers, id: \.self) { number in
                    Text("\(number)")
                        .tag(number)
                }
            }
        }
    }
}
