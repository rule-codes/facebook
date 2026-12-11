extension Facebook.Threads.Container {
    @frozen public enum Field: String, Hashable, Sendable, CaseIterable {
        case id
        case status
        case reason = "error_message"
    }
}
