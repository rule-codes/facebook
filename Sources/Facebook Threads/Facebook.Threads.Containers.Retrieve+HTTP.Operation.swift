public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Facebook.Threads.Containers.Retrieve: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        Facebook.Threads.version
        \.id
        HTTP.Query.Field<Facebook.Fields<Facebook.Threads.Container.Field>>("fields")
        HTTP.Bearer()
    }
}
