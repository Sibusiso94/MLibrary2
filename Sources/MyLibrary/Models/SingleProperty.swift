import Foundation

public struct SingleProperty {
    public var id: String
    var propertyName: String
    var numberOfBedrooms: Int
    var numberOfBathrooms: Int
    var tennantID: String
    
    public init(id: String = UUID().uuidString,
                     propertyName: String,
                     numberOfBedrooms: Int,
                     numberOfBathrooms: Int,
                     tennantID: String = "") {
        self.id = id
        self.propertyName = propertyName
        self.numberOfBedrooms = numberOfBedrooms
        self.numberOfBathrooms = numberOfBathrooms
        self.tennantID = tennantID
    }
}
