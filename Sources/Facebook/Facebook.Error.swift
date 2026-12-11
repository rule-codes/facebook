import Coder_Macros
public import JSON
public import JSON_Macros

extension Facebook {
    @Coded(nulls: .omitted)
    @frozen public struct Error: JSON.Coded, Hashable, Sendable {
        public var message: String?
        public var type: String?
        public var code: Int?
        @Named("error_subcode")
        public var subcode: Int?
        @Named("fbtrace_id")
        public var trace: String?

        public init(message: String? = nil, type: String? = nil, code: Int? = nil, subcode: Int? = nil, trace: String? = nil) {
            self.message = message
            self.type = type
            self.code = code
            self.subcode = subcode
            self.trace = trace
        }
    }
}

extension Facebook.Error {
    public static var missing: Self {
        Self(message: "Unsupported get request. Object does not exist or cannot be loaded.", type: "GraphMethodException", code: 100, subcode: 33)
    }

    public var missing: Bool { code == 100 && subcode == 33 }
}
