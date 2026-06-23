import SwiftUI

/**A view that allows one to caputure **Building Property** information.
 
 Tapping on the button allows to capture `data` and `selectedUnit` information and utitlise it through the `action`.
 
 - Important: The view expects two bindings. the `data` binding requires a `NewDataModel` and the `selectedUnit` binding requires a `BuildingUnit`:
 ````
 NewDataModel(id: <#T##String#>,
 name: <#T##String#>,
 address: <#T##String#>,
 numberOfUnits: <#T##String#>,
 numberOfUnitsOccupied: <#T##String#>,
 buildingNumber: <#T##String#>,
 unitID: <#T##String#>)
 ````
 ````
 BuildingUnit(buildingID: <#String#>, unitNumber: <#Int#>)
 ````
 
 The following example shows how to use AddNewView:
 ````
 AddTenantView(data: $data,
 selectedProperty: newBuilding.name,
 availableUnits: availableUnits,
 selectedUnit: $selectedUnit) {
 print(data)
 print(selectedUnit)
 }
 ````
 */

import SwiftUI

public struct AddView: View {
    var title: String?
    var image: Image
    var width: CGFloat
    var height: CGFloat
    var buttonTitle: String
    var buttonColour: Color
    var action: () -> Void
    
    public init(title: String? = nil,
                image: Image,
                width: CGFloat,
                height: CGFloat,
                buttonTitle: String,
                buttonColour: Color = Color.white,
                action: @escaping () -> Void) {
        self.title = title
        self.image = image
        self.width = width
        self.height = height
        self.buttonTitle = buttonTitle
        self.buttonColour = buttonColour
        self.action = action
    }
    
    public var body: some View {
        ZStack {
            Color("PastelGrey")
            
            VStack(spacing: 30) {
                if let title = title {
                    Text(title)
                        .font(.title)
                        .bold()
                        .foregroundStyle(Color.black.opacity(0.9))
                }
                
                image
                    .resizable()
                    .frame(width: width, height: height)
                
                Button {
                    action()
                } label: {
                    Text(buttonTitle)
                        .padding()
                        .foregroundStyle(Color.black.opacity(0.7))
                }
                .customHorizontalPadding(isButton: true, buttonColour: buttonColour)
            }
        }
    }
}
