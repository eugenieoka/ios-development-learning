import SwiftUI

struct CatalogView: View {
    @State private var viewModel = CatalogViewModel()
    @Environment(Router.self) var router: Router
    
    let columns = [GridItem(.flexible()), GridItem(.flexible())]
    
    var body: some View {
        @Bindable var viewModel = viewModel
        ScrollView {
            if viewModel.isLoading {
                ProgressView("Loading...")
            } else {
                LazyVGrid(columns: columns, spacing: 32) {
                    ForEach(viewModel.filteredCategories) { category in
                        Button {
                            router.push(.category(category))
                        } label: {
                            CategoryCard(model: CategoryCardModel(category: category))
                        }
                    }
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 12)
            }
        }
        .searchable(text: $viewModel.searchText, prompt: "Search")
        .refreshable {
            viewModel.loadCategories()
        }
        .task {
            viewModel.loadCategories()
        }
        .alert("Error", isPresented: .constant(viewModel.errorMessage != nil)) {
            Button("OK") {
                viewModel.errorMessage = nil
            }
        } message: {
            Text(viewModel.errorMessage ?? "")
        }
    }
}
