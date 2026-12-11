public import Form

extension Facebook.Threads.Container.Create {
    @frozen public enum Kind: String, Hashable, Sendable, CaseIterable {
        case text = "TEXT"
        case video = "VIDEO"
    }
}

extension Facebook.Threads.Container.Create.Kind: Form.Coded {}
