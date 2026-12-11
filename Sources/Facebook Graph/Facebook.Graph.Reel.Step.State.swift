public import Form

extension Facebook.Graph.Reel.Step {
    @frozen public enum State: String, Hashable, Sendable, CaseIterable {
        case published = "PUBLISHED"
        case draft = "DRAFT"
    }
}

extension Facebook.Graph.Reel.Step.State: Form.Coded {}
