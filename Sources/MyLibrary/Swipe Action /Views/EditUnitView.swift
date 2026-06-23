import SwiftUI

public struct EditUnitView: View {
    @StateObject var viewModel = SwipeActionViewModel()
    @State var showSecondView = false
    var units: [SingleUnit]
    
    public init(units: [SingleUnit]) {
        self.units = units
    }
    
    public var body: some View {
        ZStack {
            Color("PastelGrey")
                .ignoresSafeArea()
            
                VStack {
                    ZStack {
                        ForEach(units) { unit in
//                            StackCardView(unit: unit)
//                                .environmentObject(viewModel)
//                                .padding()
                        }
                        
                    }
                    .padding(.vertical)
                    
                    BottomNavigation(displayUnits: units) {
                        
                    }
                }
            
        }
    }
}
