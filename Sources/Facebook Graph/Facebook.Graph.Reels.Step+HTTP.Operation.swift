public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Facebook.Graph.Reels.Step: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        Facebook.Graph.version
        \.page
        "video_reels"
        HTTP.Body.form(Facebook.Graph.Reel.Step.self)
        HTTP.Bearer()
    }
}
