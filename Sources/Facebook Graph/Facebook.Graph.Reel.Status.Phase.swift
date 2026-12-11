import Coder_Macros
public import JSON
public import JSON_Macros

extension Facebook.Graph.Reel.Status {
    @Coded(nulls: .omitted)
    @frozen public struct Phase: JSON.Coded, Hashable, Sendable {
        public var status: String?
        @Named("publish_status")
        public var publication: String?
        public var error: Facebook.Error?

        public init(status: String? = nil, publication: String? = nil, error: Facebook.Error? = nil) {
            self.status = status
            self.publication = publication
            self.error = error
        }
    }
}
