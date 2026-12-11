public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Facebook.Graph {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            func video(
                id: Facebook.Graph.Reel.ID,
                authorization: Facebook.Graph.Upload.Authorization,
                file: Facebook.Graph.Upload.File
            ) async throws(Facebook.Failure) -> Facebook.Success
        }
    }
}

extension Facebook.Graph.Upload: HTTP.Interface {}
