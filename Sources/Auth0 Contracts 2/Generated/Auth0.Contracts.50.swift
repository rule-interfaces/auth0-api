public import Auth0_Types
public import Auth0_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts2.Guardian.Factors.Sms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Auth0.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Auth0.GetGuardianFactorSmsTemplatesResponseContent>
            func replace(_ request: Auth0Contracts2.Guardian.Factors.Sms.Templates.Request.Replace) async throws(Auth0.Failure) -> Auth0.SetGuardianFactorSmsTemplatesResponseContent
        }
    }
}

extension Auth0Contracts2.Guardian.Factors.Sms.Templates: HTTP.Interface {}

extension Auth0Contracts2.Guardian.Factors.Sms.Templates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/guardian/factors/sms/templates"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Auth0.GetGuardianFactorSmsTemplatesResponseContent.Codec>>, Auth0.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Auth0.GetGuardianFactorSmsTemplatesResponseContent.coder)), or: Auth0.Failure.refusal)
    }
}

extension Auth0Contracts2.Guardian.Factors.Sms.Templates.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/guardian/factors/sms/templates"
        HTTP.Body.json(Auth0Contracts2.Guardian.Factors.Sms.Templates.Request.Replace.self)
    }
}

extension Auth0Contracts2.Guardian.Factors.Sms.Templates {
    public enum Request {}
}

extension Auth0Contracts2.Guardian.Factors.Sms.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enrollmentMessage: String
        public var verificationMessage: String

        public init(enrollmentMessage: String, verificationMessage: String) {
            self.enrollmentMessage = enrollmentMessage
            self.verificationMessage = verificationMessage
        }
    }
}
