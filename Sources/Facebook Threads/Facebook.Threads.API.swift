public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Facebook.Threads {
    @Interface
    @frozen public struct API: API.Interface, Sendable {
        public protocol Interface {
            var tokens: Facebook.Threads.Tokens { get }
            var profiles: Facebook.Threads.Profiles { get }
            var containers: Facebook.Threads.Containers { get }
            var posts: Facebook.Threads.Posts { get }
        }
    }
}

extension Facebook.Threads.API: HTTP.Interface {}
