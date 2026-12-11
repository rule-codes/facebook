public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Facebook.Threads {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Posts: Posts.Interface, Sendable {
        public protocol Interface {
            func retrieve(
                id: Facebook.Threads.Post.ID,
                fields: Facebook.Fields<Facebook.Threads.Post.Field>,
                access: IETF.RFC.`6750`.Bearer
            ) async throws(Facebook.Failure) -> Facebook.Threads.Post
        }
    }
}

extension Facebook.Threads.Posts: HTTP.Interface {}
