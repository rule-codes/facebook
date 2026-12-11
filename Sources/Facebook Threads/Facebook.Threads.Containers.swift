public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Facebook.Threads {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Containers: Containers.Interface, Sendable {
        public protocol Interface {
            func create(
                profile: Facebook.Threads.Profile.ID,
                _ container: Facebook.Threads.Container.Create,
                access: IETF.RFC.`6750`.Bearer
            ) async throws(Facebook.Failure) -> Facebook.Reference<Facebook.Threads.Container.ID>

            func retrieve(
                id: Facebook.Threads.Container.ID,
                fields: Facebook.Fields<Facebook.Threads.Container.Field>,
                access: IETF.RFC.`6750`.Bearer
            ) async throws(Facebook.Failure) -> Facebook.Threads.Container

            func publish(
                profile: Facebook.Threads.Profile.ID,
                _ creation: Facebook.Creation<Facebook.Threads.Container.ID>,
                access: IETF.RFC.`6750`.Bearer
            ) async throws(Facebook.Failure) -> Facebook.Reference<Facebook.Threads.Post.ID>
        }
    }
}

extension Facebook.Threads.Containers: HTTP.Interface {}
