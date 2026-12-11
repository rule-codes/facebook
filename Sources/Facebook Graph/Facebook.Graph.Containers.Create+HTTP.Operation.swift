public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Facebook.Graph.Containers.Create: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        Facebook.Graph.version
        \.account
        "media"
        HTTP.Body.form(Facebook.Graph.Container.Create.self)
        HTTP.Bearer()
    }
}
