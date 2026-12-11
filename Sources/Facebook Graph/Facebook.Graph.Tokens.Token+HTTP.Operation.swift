public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Facebook.Graph.Tokens.Token: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        Facebook.Graph.version
        "oauth/access_token"
        HTTP.Query.form(Facebook.Graph.Grant.self)
    }
}
