public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110

extension Facebook.Graph.Upload.Video: HTTP.Operation {
    public static var route: HTTP.Route<Input> {
        .post
        "video-upload"
        Facebook.Graph.version
        \.id
        HTTP.Header.Field<Facebook.Graph.Upload.Authorization>(.authorization)
        HTTP.Header.Field<Facebook.Graph.Upload.File>(Facebook.Graph.Upload.File.field)
    }
}
