import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension Facebook.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Facebook.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response

    public typealias Output = Facebook.Failure

    public typealias Buffer = HTTP.Router.Response

    public typealias Failure = HTTP.Router.Error

    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Facebook.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        guard let content = input.content else { throw .malformed }
        let envelope: Facebook.Error.Envelope
        do throws(JSON.Error) {
            envelope = try Facebook.Error.Envelope.coder.parse(content.span)
        } catch {
            throw .malformed
        }
        input.content = nil
        return envelope.error.missing ? .missing : .refused(envelope.error, input.status)
    }

    public func serialize(_ output: Facebook.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        let error: Facebook.Error
        let status: IETF.RFC.`9110`.Status
        switch output {
        case .refused(let refused, let code):
            error = refused
            status = code

        case .missing:
            error = .missing
            status = .badRequest

        case .unreachable, .unreadable:
            throw .unprintable
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try Facebook.Error.Envelope.coder.serialize(.init(error: error), into: &text)
        } catch {
            throw .unprintable
        }
        buffer.status = status
        buffer.headers.remove(.contentType)
        buffer.headers.append(HTTP.Field(name: .contentType, value: .init(unchecked: "application/json")))
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}
