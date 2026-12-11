import Coder_Macros
public import Form
public import Form_Macros

extension Facebook.Graph.Reel {
    @Form
    @frozen public struct Step: Form.Coded, Hashable, Sendable {
        @Named("upload_phase")
        public var phase: Phase
        @Named("video_id")
        public var video: Facebook.Graph.Reel.ID?
        @Named("video_state")
        public var state: State?
        public var description: String?

        public init(phase: Phase, video: Facebook.Graph.Reel.ID? = nil, state: State? = nil, description: String? = nil) {
            self.phase = phase
            self.video = video
            self.state = state
            self.description = description
        }
    }
}

extension Facebook.Graph.Reel.Step {
    public static var start: Self { Self(phase: .start) }

    public static func finish(_ video: Facebook.Graph.Reel.ID, description: String) -> Self {
        Self(phase: .finish, video: video, state: .published, description: description)
    }
}
