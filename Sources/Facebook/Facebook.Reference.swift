public import JSON
public import JSON_Macros

extension Facebook {
    @Coded
    @frozen public struct Reference<ID: JSON.Coded & Hashable & Sendable>: JSON.Coded, Hashable, Sendable {
        public var id: ID

        public init(id: ID) {
            self.id = id
        }
    }
}
