import Coder_Macros
public import JSON
public import JSON_Macros

extension Facebook.Graph {
    @Coded(nulls: .omitted)
    @frozen public struct Page: JSON.Coded, Hashable, Sendable {
        public var id: ID
        public var name: String?
        @Named("access_token")
        public var token: String?
        @Named("instagram_business_account")
        public var instagram: Facebook.Reference<Facebook.Graph.Account.ID>?

        public init(id: ID, name: String? = nil, token: String? = nil, instagram: Facebook.Reference<Facebook.Graph.Account.ID>? = nil) {
            self.id = id
            self.name = name
            self.token = token
            self.instagram = instagram
        }
    }
}
