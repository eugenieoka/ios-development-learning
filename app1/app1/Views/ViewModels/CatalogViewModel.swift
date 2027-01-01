import SwiftUI

@Observable
class CatalogViewModel {
    var categories: [Category] = []
    var isLoading = false
    var errorMessage: String?
    
    var searchText = ""
    var filteredCategories: [Category] {
        guard !searchText.isEmpty else { return categories }
        return categories.filter { $0.name.localizedCaseInsensitiveContains(searchText) }
    }
    
    var usedForUnitTesting: Bool = false
    
    private func fromMockData() {
        isLoading = true
        defer { isLoading = false }
        
        guard let url = Bundle.main.url(forResource: "MockData", withExtension: "json") else {
            errorMessage = "Error: cannot find MockData file"
            return
        }
        
        do {
            let data = try Data(contentsOf: url)
            categories = try JSONDecoder().decode([Category].self, from: data)
        } catch {
            errorMessage = "Decoding error"
        }
    }
    
    func loadCategories() {
        if usedForUnitTesting {
            fromMockData()
        } else {
            fromMockData() //temporarily
        }
    }
}
