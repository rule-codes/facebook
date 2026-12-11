public import JSON
public import JSON_Macros

extension Facebook.Error {
    @Coded
    @frozen public struct Envelope: JSON.Coded, Hashable, Sendable {
        public var error: Facebook.Error

        public init(error: Facebook.Error) {
            self.error = error
        }
    }
}
