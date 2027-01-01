import SwiftUI

struct CategoryView: View {
    let category: Category

    var body: some View {
        Text(category.name)
    }
}
