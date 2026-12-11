import Coder_Macros
public import Form
public import Form_Macros

extension Facebook.Threads.Container {
    @Form
    @frozen public struct Create: Form.Coded, Hashable, Sendable {
        @Named("media_type")
        public var type: Kind
        @Named("video_url")
        public var video: IETF.RFC.`3986`.URI?
        public var text: String?

        public init(type: Kind, video: IETF.RFC.`3986`.URI? = nil, text: String? = nil) {
            self.type = type
            self.video = video
            self.text = text
        }
    }
}

extension Facebook.Threads.Container.Create {
    public static func video(_ video: IETF.RFC.`3986`.URI, text: String) -> Self {
        Self(type: .video, video: video, text: text)
    }
}
