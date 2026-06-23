import SwiftUI

public struct BottomNavigation: View {
    var displayUnits: [SingleUnit]
    var action: () -> Void
    
    public init(displayUnits: [SingleUnit], action: @escaping () -> Void) {
        self.displayUnits = displayUnits
        self.action = action
    }
    
    public var body: some View {
        HStack(spacing: 15) {
            CustomSwipeButton(image: Image(systemName: "heart.fill"), size: 18, backgroundColour: .red.opacity(0.5)) {
                doSwipe()
                action()
            }
        }
    }
    
    func doSwipe(rightSwipe: Bool = false) {
        guard let first = displayUnits.first else { return }
        
        // Using Notification to post and receive in Stack Cards
        NotificationCenter.default.post(name: NSNotification.Name("ACTIONFROMBUTTON"), object: nil, userInfo: [
            "id": first.UnitNumber,
            "rightSwipe": rightSwipe
        ])
    }
}
