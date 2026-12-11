public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Facebook.Graph {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Reels: Reels.Interface, Sendable {
        public protocol Interface {
            func step(
                page: Facebook.Graph.Page.ID,
                _ step: Facebook.Graph.Reel.Step,
                access: IETF.RFC.`6750`.Bearer
            ) async throws(Facebook.Failure) -> Facebook.Graph.Reel.Step.Outcome

            func retrieve(
                id: Facebook.Graph.Reel.ID,
                fields: Facebook.Fields<Facebook.Graph.Reel.Field>,
                access: IETF.RFC.`6750`.Bearer
            ) async throws(Facebook.Failure) -> Facebook.Graph.Reel
        }
    }
}

extension Facebook.Graph.Reels: HTTP.Interface {}
