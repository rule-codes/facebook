import Coder_Macros
public import Form
public import Form_Macros

extension Facebook.Threads {
    @Form
    @frozen public struct Grant: Form.Coded, Hashable, Sendable {
        @Named("client_id")
        public var client: String?
        @Named("client_secret")
        public var secret: String?
        public var code: String?
        @Named("grant_type")
        public var kind: Kind
        @Named("redirect_uri")
        public var redirect: IETF.RFC.`3986`.URI?
        @Named("access_token")
        public var token: String?

        public init(
            client: String? = nil,
            secret: String? = nil,
            code: String? = nil,
            kind: Kind,
            redirect: IETF.RFC.`3986`.URI? = nil,
            token: String? = nil
        ) {
            self.client = client
            self.secret = secret
            self.code = code
            self.kind = kind
            self.redirect = redirect
            self.token = token
        }
    }
}

extension Facebook.Threads.Grant {
    public static func code(_ code: String, redirect: IETF.RFC.`3986`.URI, credential: Facebook.Credential) -> Self {
        let code = code.hasSuffix("#_") ? String(code.dropLast(2)) : code
        return Self(client: credential.id, secret: credential.secret, code: code, kind: .code, redirect: redirect)
    }

    public static func exchange(_ token: String, credential: Facebook.Credential) -> Self {
        Self(secret: credential.secret, kind: .exchange, token: token)
    }

    public static func refresh(_ token: String) -> Self {
        Self(kind: .refresh, token: token)
    }
}
