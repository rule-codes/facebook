public import JSON
public import JSON_Macros

extension Facebook.Graph {
    @Coded(nulls: .omitted)
    @frozen public struct Media: JSON.Coded, Hashable, Sendable {
        public var id: ID
        public var permalink: IETF.RFC.`3986`.URI?
        public var caption: String?
        public var timestamp: String?

        public init(id: ID, permalink: IETF.RFC.`3986`.URI? = nil, caption: String? = nil, timestamp: String? = nil) {
            self.id = id
            self.permalink = permalink
            self.caption = caption
            self.timestamp = timestamp
        }
    }
}
