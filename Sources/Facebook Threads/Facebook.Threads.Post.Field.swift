extension Facebook.Threads.Post {
    @frozen public enum Field: String, Hashable, Sendable, CaseIterable {
        case id
        case permalink
    }
}
