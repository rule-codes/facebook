public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Facebook.Graph.Containers.Publish: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        Facebook.Graph.version
        \.account
        "media_publish"
        HTTP.Body.form(Facebook.Creation<Facebook.Graph.Container.ID>.self)
        HTTP.Bearer()
    }
}
