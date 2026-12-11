public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Facebook.Threads {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Profiles: Profiles.Interface, Sendable {
        public protocol Interface {
            func me(
                fields: Facebook.Fields<Facebook.Threads.Profile.Field>,
                access: IETF.RFC.`6750`.Bearer
            ) async throws(Facebook.Failure) -> Facebook.Threads.Profile
        }
    }
}

extension Facebook.Threads.Profiles: HTTP.Interface {}
