public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON

extension Auth0Contracts3.Jobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Errors: Errors.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Auth0.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Auth0Contracts3.Jobs.Errors.Reply.Get>
        }
    }
}

extension Auth0Contracts3.Jobs.Errors: HTTP.Interface {}

extension Auth0Contracts3.Jobs.Errors.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/jobs"
        \.id
        "errors"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Auth0Contracts3.Jobs.Errors.Reply.Get.Codec>>, Auth0.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Auth0Contracts3.Jobs.Errors.Reply.Get.coder)), or: Auth0.Failure.refusal)
    }
}

extension Auth0Contracts3.Jobs.Errors {
    public enum Reply {}
}

extension Auth0Contracts3.Jobs.Errors.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case list([Auth0.GetJobErrorResponseContent])
        indirect case getJobGenericErrorResponseContent(Auth0.GetJobGenericErrorResponseContent)
        case other(JSON)
    }
}

extension Auth0Contracts3.Jobs.Errors.Reply.Get {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Auth0.has(json, ["id", "type", "status"]) { return .getJobGenericErrorResponseContent(try Auth0.GetJobGenericErrorResponseContent.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Auth0.GetJobErrorResponseContent.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Auth0.GetJobErrorResponseContent.coder).json(value)
                case .getJobGenericErrorResponseContent(let value): try Auth0.GetJobGenericErrorResponseContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
