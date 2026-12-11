public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Facebook.Graph {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Pages: Pages.Interface, Sendable {
        public protocol Interface {
            func list(
                fields: Facebook.Fields<Facebook.Graph.Page.Field>,
                limit: Int?,
                access: IETF.RFC.`6750`.Bearer
            ) async throws(Facebook.Failure) -> Facebook.Graph.List<Facebook.Graph.Page>

            func retrieve(
                id: Facebook.Graph.Page.ID,
                fields: Facebook.Fields<Facebook.Graph.Page.Field>,
                access: IETF.RFC.`6750`.Bearer
            ) async throws(Facebook.Failure) -> Facebook.Graph.Page
        }
    }
}

extension Facebook.Graph.Pages: HTTP.Interface {}
