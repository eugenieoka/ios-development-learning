import Observation

@Observable
class Router {
    var path: [Route] = []
    
    func pop() {
        if path.isEmpty { return }
        path.removeLast()
    }
    
    func push(_ route: Route) {
        path.append(route)
    }
    
    func backToRoot() {
        path.removeAll()
    }
}
