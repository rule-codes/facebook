public import JSON
public import JSON_Macros

extension Facebook.Threads {
    @Coded(nulls: .omitted)
    @frozen public struct Post: JSON.Coded, Hashable, Sendable {
        public var id: ID
        public var permalink: IETF.RFC.`3986`.URI?

        public init(id: ID, permalink: IETF.RFC.`3986`.URI? = nil) {
            self.id = id
            self.permalink = permalink
        }
    }
}
