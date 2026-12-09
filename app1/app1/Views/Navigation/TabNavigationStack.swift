import SwiftUI

struct TabNavigationStack: View {
    let tab: Tabs
    @Bindable var router: Router
    
    @ViewBuilder
    var screen: some View {
        switch tab {
        case .cart:      CartView()
        case .settings:  SettingsView()
        case .catalog:   CatalogView()
        case .favorites: FavoritesView()
        }
    }
    
    var body: some View {
        NavigationStack(path: $router.path) {
            screen
                .navigationTitle(tab.title)
                .navigationDestination(for : Route.self) { route in
                    switch route {
                    case .category(let category) : CategoryView(category: category)
                    }
                }
        }
        .environment(router)
    }
}
