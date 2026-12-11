import Facebook
import Facebook_Graph
import Facebook_Test_Support
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_3986
import IETF_RFC_9110
import Testing

extension Facebook.Graph.Upload {
    @Suite
    struct Test {
        @Suite
        struct Unit {}

        @Suite
        struct Integration {}
    }
}

extension Facebook.Graph.Upload.Test.Unit {
    @Test
    func `an upload is a POST with the OAuth authorization and the file_url field`() throws {
        let file = Facebook.Graph.Upload.File(address: IETF.RFC.`3986`.URI(unchecked: "https://example.com/film.mp4"))
        let call = Facebook.Graph.Upload.Call.video(id: "reel_1", authorization: .init(token: "page"), file: file)
        let request = try Facebook.Graph.Upload.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/video-upload/v27.0/reel_1")
        #expect(request.headers[.authorization].first?.text == "OAuth page")
        #expect(request.headers[Facebook.Graph.Upload.File.field].first?.text == "https://example.com/film.mp4")
        #expect(try HTTP.Law.reads(call, with: Facebook.Graph.Upload.router))
    }
}

extension Facebook.Graph.Upload.Test.Integration {
    @Test
    func `the upload built over the served fake answers with Meta's success`() async throws {
        let upload = Facebook.Graph.Upload(sending: Facebook.Graph.Upload.served(.invented))
        let file = Facebook.Graph.Upload.File(address: IETF.RFC.`3986`.URI(unchecked: "https://example.com/film.mp4"))

        #expect(try await upload.video(id: "reel_1", authorization: .init(token: "page"), file: file) == Facebook.Success(success: true))
        await #expect(throws: Facebook.Failure.missing) {
            try await upload.video(id: "9", authorization: .init(token: "page"), file: file)
        }
    }
}
