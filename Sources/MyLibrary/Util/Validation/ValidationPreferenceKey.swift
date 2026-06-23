import Foundation
import SwiftUI

public struct ValidationPreferenceKey: PreferenceKey {
    public static var defaultValue: [Bool] = []
    
    public static func reduce(value: inout [Bool], nextValue: () -> [Bool]) {
        value += nextValue()
    }
}
