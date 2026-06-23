import Foundation

extension String {
    public func getStringAsDate() -> Date {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd"
        guard let startDate = dateFormatter.date(from: self) else { return Date.now }
        return startDate
    }
}

extension Date {
    public func getDateAsString() -> String {
        return self.formatted(date: .numeric, time: .omitted)
    }
}
