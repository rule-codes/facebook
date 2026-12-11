public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Facebook.Threads.Containers.Create: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        Facebook.Threads.version
        \.profile
        "threads"
        HTTP.Body.form(Facebook.Threads.Container.Create.self)
        HTTP.Bearer()
    }
}
