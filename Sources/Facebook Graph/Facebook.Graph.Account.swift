public import JSON
public import JSON_Macros

extension Facebook.Graph {
    @Coded(nulls: .omitted)
    @frozen public struct Account: JSON.Coded, Hashable, Sendable {
        public var id: ID
        public var username: String?

        public init(id: ID, username: String? = nil) {
            self.id = id
            self.username = username
        }
    }
}
