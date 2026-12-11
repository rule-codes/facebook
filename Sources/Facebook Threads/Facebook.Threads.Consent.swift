import Coder_Macros
public import Form
public import Form_Macros

extension Facebook.Threads {
    @Form
    @frozen public struct Consent: Form.Coded, Hashable, Sendable {
        @Named("client_id")
        public var client: String
        @Named("redirect_uri")
        public var redirect: IETF.RFC.`3986`.URI
        public var scope: String
        @Named("response_type")
        public var response: String
        public var state: String

        public init(client: String, redirect: IETF.RFC.`3986`.URI, scope: String, response: String, state: String) {
            self.client = client
            self.redirect = redirect
            self.scope = scope
            self.response = response
            self.state = state
        }
    }
}

extension Facebook.Threads.Consent {
    public init(credential: Facebook.Credential, redirect: IETF.RFC.`3986`.URI, scopes: [String], state: String) {
        self.init(client: credential.id, redirect: redirect, scope: scopes.joined(separator: ","), response: "code", state: state)
    }

    public var address: IETF.RFC.`3986`.URI {
        get throws(Form.Error) {
            IETF.RFC.`3986`.URI(unchecked: "https://threads.com/oauth/authorize?" + (try Self.fields.text(self)))
        }
    }
}
