public import Form

extension Facebook.Graph.Container.Create {
    @frozen public enum Kind: String, Hashable, Sendable, CaseIterable {
        case reels = "REELS"
    }
}

extension Facebook.Graph.Container.Create.Kind: Form.Coded {}
