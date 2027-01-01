import Testing
@testable import app1

@MainActor
@Suite("Router Tests")
struct RouterTests {
    private func makeCategory() -> Category {
        Category(id: "1", name: "SOFAS", thumbnailUrl: nil, subcategories: nil)
    }
    
    @Test("Push adds route")
    func pushAddsRoute() {
        let router = Router()
        let category = makeCategory()
        router.push(.category(category))
        #expect(router.path.count == 1)
    }
    
    @Test("Pop removes route")
    func popRemovesRoute() {
        let router = Router()
        let category = makeCategory()
        router.push(.category(category))
        router.pop()
        #expect(router.path.isEmpty)
    }
    
    @Test("Pop from empty route does nothing")
    func popFromEmptyRouteDoesNothing() {
        let router = Router()
        router.pop()
        #expect(router.path.isEmpty)
    }
    
    @Test("BackToRoot empties path")
    func backToRootEmptiesPath() {
        let router = Router()
        let category1 = makeCategory()
        let category2 = makeCategory()
        router.push(.category(category1))
        router.push(.category(category2))
        router.backToRoot()
        #expect(router.path.isEmpty)
    }
}
