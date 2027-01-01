import Testing
import UIKit
@testable import app1

@Suite("Image constants")
struct ImageConstantsTests {
    
    @Test("Category image exists", arguments: ImageName.Category.allCases)
    func categoryImageExists(image: ImageName.Category) throws {
        _ = try #require(UIImage(named: image.rawValue),
                         "Missing asset: \(image.rawValue)")
    }
    
    @Test("Tab image exists", arguments: ImageName.Tab.allCases)
    func tabImageExists(image: ImageName.Tab) throws {
        _ = try #require(UIImage(named: image.rawValue),
                         "Missing asset: \(image.rawValue)")
    }
}
