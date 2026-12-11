extension Facebook.Graph.Reel {
    @frozen public enum Field: String, Hashable, Sendable, CaseIterable {
        case id
        case status
        case permalink = "permalink_url"
    }
}
