public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Facebook.Graph {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Tokens: Tokens.Interface, Sendable {
        public protocol Interface {
            func token(_ grant: Facebook.Graph.Grant) async throws(Facebook.Failure) -> Facebook.Token
        }
    }
}

extension Facebook.Graph.Tokens: HTTP.Interface {}
