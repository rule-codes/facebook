public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Facebook.Threads.Profiles.Me: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .get
        Facebook.Threads.version
        "me"
        HTTP.Query.Field<Facebook.Fields<Facebook.Threads.Profile.Field>>("fields")
        HTTP.Bearer()
    }
}
