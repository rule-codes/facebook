public import Facebook_Graph
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import Interface

extension Facebook.Graph.API {
    @frozen
    public enum Laws {}
}

extension Facebook.Graph.API.Laws {
    public static func reads(_ call: Facebook.Graph.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Facebook.Graph.API.router)
    }

    public static func answers<Head: HTTP.Answered>(
        _ operation: Head.Type,
        _ input: Head.Input,
        at path: Interface.Path<Facebook.Graph.API, Head.Owner>,
        as implementation: Facebook.Graph.API
    ) async -> Bool
    where Head.Input: Copyable, Head.Output: Equatable & Copyable, Head.Failure: Equatable {
        await HTTP.Law.answers(operation, input, at: path, as: implementation)
    }
}
