public import Facebook_Graph
public import HTTP
public import HTTP_Router
import HTTP_Router_Interface

extension Facebook.Graph.API {
    public static func holding(
        pages: [Facebook.Graph.Page],
        accounts: [Facebook.Graph.Account] = [],
        media: [Facebook.Graph.Media] = []
    ) -> Self {
        Self(
            tokens: .invented,
            pages: .holding(pages),
            accounts: .holding(accounts),
            reels: .invented,
            containers: .invented,
            media: .holding(media)
        )
    }

    public static func served(_ api: Facebook.Graph.API) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
        { request in await HTTP.answer(request, with: api) }
    }
}
