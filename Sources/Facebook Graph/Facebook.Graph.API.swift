public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Facebook.Graph {
    @Interface
    @frozen public struct API: API.Interface, Sendable {
        public protocol Interface {
            var tokens: Facebook.Graph.Tokens { get }
            var pages: Facebook.Graph.Pages { get }
            var accounts: Facebook.Graph.Accounts { get }
            var reels: Facebook.Graph.Reels { get }
            var containers: Facebook.Graph.Containers { get }
            var media: Facebook.Graph.Medias { get }
        }
    }
}

extension Facebook.Graph.API: HTTP.Interface {}
