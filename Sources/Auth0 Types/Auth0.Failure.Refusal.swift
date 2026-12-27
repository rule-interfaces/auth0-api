public import Auth0_Types_1
import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension Auth0.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Auth0.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Auth0.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Auth0.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var explanation: Auth0.Failure.Explanation?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                explanation = try Auth0.Failure.Explanation.coder.parse(content.span)
            } catch {
                explanation = nil
            }
        }
        input.content = nil
        return .refused(input.status, code: explanation?.code ?? explanation?.error, reason: explanation?.message)
    }

    public func serialize(_ output: Auth0.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let code, let reason) = output else { throw .unprintable }
        buffer.status = status
        guard code != nil || reason != nil else {
            buffer.content = nil
            return
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try Auth0.Failure.Explanation.coder.serialize(Auth0.Failure.Explanation(code: code, message: reason), into: &text)
        } catch {
            throw .unprintable
        }
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension Auth0.Failure.Refusal: Swift.Equatable {}
extension Auth0.Failure.Refusal: Swift.Hashable {}
