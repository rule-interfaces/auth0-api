public import Auth0_Types
public import Auth0_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts1.Clients.Cimd {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Register: Register.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: Auth0Contracts1.Clients.Cimd.Register.RequestValues.CallAsFunction
            ) async throws(Auth0.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Auth0.RegisterCimdClientResponseContent>
        }
    }
}

extension Auth0Contracts1.Clients.Cimd.Register: HTTP.Interface {}

extension Auth0Contracts1.Clients.Cimd.Register.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/clients/cimd/register"
        HTTP.Body.json(Auth0Contracts1.Clients.Cimd.Register.RequestValues.CallAsFunction.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Auth0.RegisterCimdClientResponseContent.Codec>>, Auth0.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Auth0.RegisterCimdClientResponseContent.coder)), or: Auth0.Failure.refusal)
    }
}

extension Auth0Contracts1.Clients.Cimd.Register {
    public enum RequestValues {}
}

extension Auth0Contracts1.Clients.Cimd.Register.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var externalClientId: String

        public init(externalClientId: String) {
            self.externalClientId = externalClientId
        }
    }
}
