import Foundation
import SwiftUI

public struct ValidationModifier: ViewModifier {
    let validation: () -> Bool
    
    public func body(content: Content) -> some View {
        content
            .preference(
                key: ValidationPreferenceKey.self,
                value: [validation()]
            )
    }
}
