extension Facebook.Graph.Page {
    @frozen public enum Field: String, Hashable, Sendable, CaseIterable {
        case id
        case name
        case token = "access_token"
        case instagram = "instagram_business_account"
    }
}
