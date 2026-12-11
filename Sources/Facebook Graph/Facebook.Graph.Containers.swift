public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Facebook.Graph {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Containers: Containers.Interface, Sendable {
        public protocol Interface {
            func create(
                account: Facebook.Graph.Account.ID,
                _ container: Facebook.Graph.Container.Create,
                access: IETF.RFC.`6750`.Bearer
            ) async throws(Facebook.Failure) -> Facebook.Reference<Facebook.Graph.Container.ID>

            func retrieve(
                id: Facebook.Graph.Container.ID,
                fields: Facebook.Fields<Facebook.Graph.Container.Field>,
                access: IETF.RFC.`6750`.Bearer
            ) async throws(Facebook.Failure) -> Facebook.Graph.Container

            func publish(
                account: Facebook.Graph.Account.ID,
                _ creation: Facebook.Creation<Facebook.Graph.Container.ID>,
                access: IETF.RFC.`6750`.Bearer
            ) async throws(Facebook.Failure) -> Facebook.Reference<Facebook.Graph.Media.ID>
        }
    }
}

extension Facebook.Graph.Containers: HTTP.Interface {}
