public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Facebook.Graph {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Medias: Medias.Interface, Sendable {
        public protocol Interface {
            func list(
                account: Facebook.Graph.Account.ID,
                fields: Facebook.Fields<Facebook.Graph.Media.Field>,
                limit: Int?,
                access: IETF.RFC.`6750`.Bearer
            ) async throws(Facebook.Failure) -> Facebook.Graph.List<Facebook.Graph.Media>

            func retrieve(
                id: Facebook.Graph.Media.ID,
                fields: Facebook.Fields<Facebook.Graph.Media.Field>,
                access: IETF.RFC.`6750`.Bearer
            ) async throws(Facebook.Failure) -> Facebook.Graph.Media
        }
    }
}

extension Facebook.Graph.Medias: HTTP.Interface {}
