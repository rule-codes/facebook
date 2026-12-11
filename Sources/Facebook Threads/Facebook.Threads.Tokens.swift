public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Facebook.Threads {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Tokens: Tokens.Interface, Sendable {
        public protocol Interface {
            func token(_ grant: Facebook.Threads.Grant) async throws(Facebook.Failure) -> Facebook.Token

            func exchange(_ grant: Facebook.Threads.Grant) async throws(Facebook.Failure) -> Facebook.Token

            func refresh(_ grant: Facebook.Threads.Grant) async throws(Facebook.Failure) -> Facebook.Token
        }
    }
}

extension Facebook.Threads.Tokens: HTTP.Interface {}
