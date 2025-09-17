import Foundation

public enum Field: Int, Hashable {
    case name
    case address
}

public enum ErrorMessage: String, Hashable {
    case numberOfUnitsError = "The number of units occupied cannot exceed the number of units."
    case tenantIDError = "Invalid ID number"
}

public enum TennantField: Int, Hashable {
    case name
    case surname
    case address
    case reference
    case buildingNumber
    case UnitNumber
    case tennantID
    case company
    case position
    case monthlyIncome
}
