public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Facebook.Threads.Tokens.Token: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        "oauth/access_token"
        HTTP.Body.form(Facebook.Threads.Grant.self)
    }
}
