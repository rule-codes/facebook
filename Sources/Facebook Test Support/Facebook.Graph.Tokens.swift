import Facebook
public import Facebook_Graph
import IETF_RFC_9110

extension Facebook.Graph.Tokens {
    public static var invented: Self {
        Self(token: { input throws(Facebook.Failure) in
            if let code = input.grant.code { return Facebook.Token(access: "short-" + code, type: "bearer", lifetime: 3_600) }
            if let token = input.grant.exchanged { return Facebook.Token(access: "long-" + token, type: "bearer", lifetime: 5_184_000) }
            throw .refused(Facebook.Error(message: "Missing code or token", type: "OAuthException", code: 100), .badRequest)
        })
    }
}
