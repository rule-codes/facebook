public import Form
public import JSON

extension Facebook.Graph.Container {
    @frozen public struct ID: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension Facebook.Graph.Container.ID: LosslessStringConvertible {
    public init(_ description: String) {
        self.init(rawValue: description)
    }

    public var description: String { rawValue }
}

extension Facebook.Graph.Container.ID: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension Facebook.Graph.Container.ID: JSON.Coded, Form.Coded {}
