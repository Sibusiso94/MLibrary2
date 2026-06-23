import SwiftUI

public struct CustomMenuButton: View {
    var option1Action: () -> Void
    var option2Action: () -> Void
    
    public init(option1Action: @escaping () -> Void,
         option2Action: @escaping () -> Void) {
        self.option1Action = option1Action
        self.option2Action = option2Action
    }
    
    public var body: some View {
        Menu {
            Button {
                option1Action()
            } label: {
                Label("Edit", systemImage: "pencil")
            }
            
            Button(role: .destructive) {
                option2Action()
            } label: {
                Label("Delete", systemImage: "trash")
            }
        } label: {
            Label("", systemImage: "ellipsis.circle")
        }
    }
}
