extension Facebook.Graph.Container {
    @frozen public enum Field: String, Hashable, Sendable, CaseIterable {
        case id
        case status = "status_code"
        case reason = "status"
    }
}
