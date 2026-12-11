import Byte
import Coder
import Facebook
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Testing

extension Facebook.Failure {
    @Suite
    struct Test {
        @Suite
        struct Unit {}
    }
}

extension Facebook.Failure.Test.Unit {
    static func response(_ status: IETF.RFC.`9110`.Status, _ body: String) -> HTTP.Router.Response {
        var response = HTTP.Router.Response(status: status)
        response.content = Array(body.utf8).map(Byte.init(bitPattern:))
        return response
    }

    @Test
    func `Meta's code 100 with subcode 33 is read as missing`() throws {
        var response = Self.response(
            .badRequest,
            #"{"error":{"message":"Unsupported get request.","type":"GraphMethodException","code":100,"error_subcode":33,"fbtrace_id":"A"}}"#
        )

        #expect(try Facebook.Failure.refusal.parse(&response) == .missing)
    }

    @Test
    func `any other error of Meta is a refusal with its status`() throws {
        var response = Self.response(.forbidden, #"{"error":{"message":"No permission","type":"OAuthException","code":10}}"#)

        #expect(try Facebook.Failure.refusal.parse(&response) == .refused(Facebook.Error(message: "No permission", type: "OAuthException", code: 10), .forbidden))
    }

    @Test
    func `a success is no refusal and a refusal without Meta's error cannot be read`() {
        var success = Self.response(.ok, #"{"id":"1"}"#)
        var garbled = Self.response(.badGateway, "<html>")

        #expect(throws: HTTP.Router.Error.mismatch) { try Facebook.Failure.refusal.parse(&success) }
        #expect(throws: HTTP.Router.Error.malformed) { try Facebook.Failure.refusal.parse(&garbled) }
    }

    @Test
    func `missing is written as Meta writes it and read back as missing`() throws {
        var response = HTTP.Router.Response(status: .ok)
        try Facebook.Failure.refusal.serialize(.missing, into: &response)

        #expect(response.status == .badRequest)
        #expect(try Facebook.Failure.refusal.parse(&response) == .missing)
    }

    @Test
    func `the fields of a read are its names joined by commas, and an unknown name reads as none`() {
        #expect(Facebook.Fields<Field>([.id, .name]).description == "id,name")
        #expect(Facebook.Fields<Field>("id,name") == [.id, .name])
        #expect(Facebook.Fields<Field>("id,other") == nil)
    }

    enum Field: String, Hashable, Sendable, CaseIterable {
        case id
        case name
    }
}
