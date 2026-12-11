import Facebook
public import Facebook_Threads
import IETF_RFC_9110

extension Facebook.Threads.Tokens {
    public static var invented: Self {
        Self(
            token: { input throws(Facebook.Failure) in
                guard input.grant.kind == .code, let code = input.grant.code else { throw .refused(.grant, .badRequest) }
                return Facebook.Token(access: "short-" + code, type: "bearer", lifetime: 3_600)
            },
            exchange: { input throws(Facebook.Failure) in
                guard input.grant.kind == .exchange, let token = input.grant.token else { throw .refused(.grant, .badRequest) }
                return Facebook.Token(access: "long-" + token, type: "bearer", lifetime: 5_184_000)
            },
            refresh: { input throws(Facebook.Failure) in
                guard input.grant.kind == .refresh, let token = input.grant.token else { throw .refused(.grant, .badRequest) }
                return Facebook.Token(access: "renewed-" + token, type: "bearer", lifetime: 5_184_000)
            }
        )
    }
}

extension Facebook.Error {
    static var grant: Self { Self(message: "Unsupported grant_type", type: "OAuthException", code: 100) }
}
