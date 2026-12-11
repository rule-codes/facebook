public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Facebook.Graph {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            func retrieve(
                id: Facebook.Graph.Account.ID,
                fields: Facebook.Fields<Facebook.Graph.Account.Field>,
                access: IETF.RFC.`6750`.Bearer
            ) async throws(Facebook.Failure) -> Facebook.Graph.Account
        }
    }
}

extension Facebook.Graph.Accounts: HTTP.Interface {}
