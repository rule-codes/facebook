extension Facebook.Graph.Media {
    @frozen public enum Field: String, Hashable, Sendable, CaseIterable {
        case id
        case permalink
        case caption
        case timestamp
    }
}
