public import IETF_RFC_9110

extension Facebook {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(Facebook.Error, IETF.RFC.`9110`.Status)
        case missing
        case unreachable
        case unreadable
    }
}

extension Facebook.Failure {
    public static func found<Value>(_ read: () async throws(Facebook.Failure) -> Value) async throws(Facebook.Failure) -> Value? {
        do {
            return try await read()
        } catch .missing {
            return nil
        }
    }
}
