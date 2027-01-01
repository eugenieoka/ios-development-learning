import SwiftUI

struct MainTabView: View {
    @State private var viewModel = MainTabViewModel()
    
    @State private var catalogRouter = Router()
    @State private var favoritesRouter = Router()
    @State private var cartRouter = Router()
    @State private var settingsRouter = Router()
    
    var body: some View {
        TabView(selection: $viewModel.selection) {
            ForEach(viewModel.tabs, id: \.self) { tab in
                Tab(value: tab) {
                    TabNavigationStack(tab: tab, router: router(for: tab))
                } label: {
                    Label {
                        Text(tab.title)
                    } icon: {
                        Image(tab.icon.rawValue)
                            .renderingMode(viewModel.selection == tab ? .template : .original)
                    }
                }
            }
        }
        .tint(.appOliv)
    }
    
    private func router(for tab: Tabs) -> Router {
        switch tab {
        case .catalog:   return catalogRouter
        case .favorites: return favoritesRouter
        case .cart:      return cartRouter
        case .settings:  return settingsRouter
        }
    }
}
