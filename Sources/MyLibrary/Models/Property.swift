import Foundation

public class Property: ObservableObject {
    public var id: String
    public var buildingID: String
    public var isASingle: Bool
    public var buildingName: String
    public var buildingAddress: String
    public var numberOfUnits: String
    public var numberOfUnitsOccupied: String
    public var units: [String]
    
    public init(id: String = UUID().uuidString,
                buildingID: String,
                     isASingle: Bool = false,
                     buildingName: String,
                     buildingAddress: String,
                     numberOfUnits: String,
                     numberOfUnitsOccupied: String,
                     units: [String] = []) {
        self.id = id
        self.buildingID = UUID().uuidString
        self.isASingle = isASingle
        self.buildingName = buildingName
        self.buildingAddress = buildingAddress
        self.numberOfUnits = numberOfUnits
        self.numberOfUnitsOccupied = numberOfUnitsOccupied
        self.units = units
    }
}
