import Coder_Macros
public import JSON
public import JSON_Macros

extension Facebook.Graph.Reel.Step {
    @Coded(nulls: .omitted)
    @frozen public struct Outcome: JSON.Coded, Hashable, Sendable {
        @Named("video_id")
        public var video: Facebook.Graph.Reel.ID?
        @Named("upload_url")
        public var upload: String?
        public var success: Bool?

        public init(video: Facebook.Graph.Reel.ID? = nil, upload: String? = nil, success: Bool? = nil) {
            self.video = video
            self.upload = upload
            self.success = success
        }
    }
}
