import Foundation

struct Property: Identifiable, Hashable {
    let id: UUID
    var title: String
    var address: String
    var price: Double
    var bedrooms: Int
    var bathrooms: Int
    var squareFeet: Int
    var type: PropertyType
    var description: String
    var isActive: Bool

    var formattedPrice: String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.maximumFractionDigits = 0
        return formatter.string(from: NSNumber(value: price)) ?? "$\(Int(price))"
    }

    var specs: String {
        "\(bedrooms) BD | \(bathrooms) BA | \(squareFeet.formatted()) sqft"
    }

    enum PropertyType: String, CaseIterable, Hashable {
        case house = "House"
        case apartment = "Apartment"
        case condo = "Condo"
        case townhouse = "Townhouse"
        case land = "Land"
        case commercial = "Commercial"

        var iconName: String {
            switch self {
            case .house: return "house.fill"
            case .apartment: return "building.fill"
            case .condo: return "building.2.fill"
            case .townhouse: return "house.and.flag.fill"
            case .land: return "map.fill"
            case .commercial: return "storefront.fill"
            }
        }
    }
}
