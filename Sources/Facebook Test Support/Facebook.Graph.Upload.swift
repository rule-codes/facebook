import Facebook
public import Facebook_Graph
public import HTTP
public import HTTP_Router
import HTTP_Router_Interface

extension Facebook.Graph.Upload {
    public static var invented: Self {
        Self(video: { input throws(Facebook.Failure) in
            guard input.id.description.hasPrefix("reel_") else { throw .missing }
            return Facebook.Success(success: true)
        })
    }

    public static func served(_ upload: Facebook.Graph.Upload) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
        { request in await HTTP.answer(request, with: upload) }
    }
}
