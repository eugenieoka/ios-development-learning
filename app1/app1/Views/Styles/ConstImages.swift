enum ImageName {
    enum Category: String, CaseIterable {
        case couch    = "Couch"
        case table    = "Table"
        case chair    = "Chair"
        case lamp     = "Lamp"
        case wardrobe = "Wardrobe"
        case bed      = "Bed"
        case fail     = "collection"
    }
    
    enum Tab: String, CaseIterable {
        case catalog   = "collection"
        case favorites = "heart"
        case cart      = "cart"
        case settings  = "glyph"
    }
}
