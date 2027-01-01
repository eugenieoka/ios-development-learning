import Testing
import Foundation
@testable import app1

@MainActor
@Suite("Catalog ViewModel Tests")
struct CatalogViewModelTests {
    
    @Test("MockData parcing is correct")
    func mockDataParsing() throws {
        
        let viewModel = CatalogViewModel()
        viewModel.usedForUnitTesting = true
        viewModel.loadCategories()
        #expect(viewModel.categories.count == 9)
        #expect(viewModel.errorMessage == nil)
        
        let mirrors = viewModel.categories.first { $0.name == "MIRRORS" }
        #expect(mirrors != nil)
        #expect(mirrors?.thumbnailUrl == "")
        
        let rugs = viewModel.categories.first { $0.name == "RUGS" }
        #expect(rugs != nil)
        #expect(rugs?.thumbnailUrl == nil)
        
        let shelves = viewModel.categories.first { $0.name == "SHELVES" }
        #expect(shelves != nil)
        #expect(shelves?.thumbnailUrl == nil)
        #expect(shelves?.subcategories == nil)
    }
    
    private func makeLoadedViewModel() -> CatalogViewModel {
        let viewModel = CatalogViewModel()
        viewModel.loadCategories()
        return viewModel
    }
    
    @Test("Empty search returns all categories")
       func emptySearchReturnsAll() {
           let viewModel = makeLoadedViewModel()
           
           #expect(viewModel.filteredCategories.count == 9)
           #expect(viewModel.filteredCategories == viewModel.categories)
       }
    
    @Test("Search is case-insensitive")
    func searchIsCaseInsensitive() {
        let viewModel = makeLoadedViewModel()

        viewModel.searchText = "so"
        #expect(viewModel.filteredCategories.map(\.name) == ["SOFAS"])

        viewModel.searchText = "TaBlEs"
        #expect(viewModel.filteredCategories.map(\.name) == ["TABLES"])
    }
    
    @Test("Search returns empty for unknown query")
    func searchReturnsEmptyForUnknownQuery() {
        let viewModel = makeLoadedViewModel()

        viewModel.searchText = "hbhbuv"
        #expect(viewModel.filteredCategories.isEmpty)
    }
}
