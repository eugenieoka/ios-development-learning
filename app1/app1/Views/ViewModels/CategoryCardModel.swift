import Foundation

struct CategoryCardModel {
    
    let category: Category
    
    var image: ImageName.Category {
        switch category.name.uppercased() {
        case "SOFAS":     return .couch
        case "TABLES":    return .table
        case "CHAIRS":    return .chair
        case "LAMPS":     return .lamp
        case "WARDROBES": return .wardrobe
        case "BEDS":      return .bed
        default:          return .fail
        }
    }
}
