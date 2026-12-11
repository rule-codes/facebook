public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Facebook.Graph.Pages.List: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        Facebook.Graph.version
        "me/accounts"
        HTTP.Query.Field<Facebook.Fields<Facebook.Graph.Page.Field>>("fields")
        HTTP.Query.Field<Int>.Optional("limit")
        HTTP.Bearer()
    }
}
