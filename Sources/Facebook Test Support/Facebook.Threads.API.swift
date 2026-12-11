public import Facebook_Threads
public import HTTP
public import HTTP_Router
import HTTP_Router_Interface

extension Facebook.Threads.API {
    public static func holding(profile: Facebook.Threads.Profile, posts: [Facebook.Threads.Post] = []) -> Self {
        Self(tokens: .invented, profiles: .holding(profile), containers: .invented, posts: .holding(posts))
    }

    public static func served(_ api: Facebook.Threads.API) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
        { request in await HTTP.answer(request, with: api) }
    }
}
