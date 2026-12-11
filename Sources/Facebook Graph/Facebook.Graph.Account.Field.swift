extension Facebook.Graph.Account {
    @frozen public enum Field: String, Hashable, Sendable, CaseIterable {
        case id
        case username
    }
}
