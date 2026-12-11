public import Form

extension Facebook.Graph.Reel.Step {
    @frozen public enum Phase: String, Hashable, Sendable, CaseIterable {
        case start
        case finish
    }
}

extension Facebook.Graph.Reel.Step.Phase: Form.Coded {}
