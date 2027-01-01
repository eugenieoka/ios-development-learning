import Foundation

enum Tabs: String, CaseIterable {
    case catalog
    case favorites
    case cart
    case settings
    
    var icon: ImageName.Tab {
        switch self {
        case .catalog: return .catalog
        case .favorites: return .favorites
        case .cart: return .cart
        case .settings: return .settings
        }
    }
    
    var title: String {
        switch self {
        case .catalog: return "Catalog"
        case .favorites: return "Favorites"
        case .cart: return "Cart"
        case .settings: return "Settings"
        }
    }
}
