public import Form

extension Facebook.Graph.Grant {
    @frozen public enum Kind: String, Hashable, Sendable, CaseIterable {
        case exchange = "fb_exchange_token"
    }
}

extension Facebook.Graph.Grant.Kind: Form.Coded {}
