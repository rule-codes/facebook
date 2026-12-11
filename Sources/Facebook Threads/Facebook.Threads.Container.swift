import Coder_Macros
public import JSON
public import JSON_Macros

extension Facebook.Threads {
    @Coded(nulls: .omitted)
    @frozen public struct Container: JSON.Coded, Hashable, Sendable {
        public var id: ID
        public var status: String?
        @Named("error_message")
        public var reason: String?

        public init(id: ID, status: String? = nil, reason: String? = nil) {
            self.id = id
            self.status = status
            self.reason = reason
        }
    }
}
