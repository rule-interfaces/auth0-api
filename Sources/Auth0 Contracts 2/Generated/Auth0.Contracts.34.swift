public import Auth0_Types
public import Auth0_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts2.Guardian.Factors.Phone.Providers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Twilio: Twilio.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Auth0.Failure) -> Auth0.GetGuardianFactorsProviderPhoneTwilioResponseContent
            func replace(_ request: Auth0Contracts2.Guardian.Factors.Phone.Providers.Twilio.Request.Replace) async throws(Auth0.Failure) -> Auth0.SetGuardianFactorsProviderPhoneTwilioResponseContent
        }
    }
}

extension Auth0Contracts2.Guardian.Factors.Phone.Providers.Twilio: HTTP.Interface {}

extension Auth0Contracts2.Guardian.Factors.Phone.Providers.Twilio.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/guardian/factors/phone/providers/twilio"
    }
}

extension Auth0Contracts2.Guardian.Factors.Phone.Providers.Twilio.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/guardian/factors/phone/providers/twilio"
        HTTP.Body.json(Auth0Contracts2.Guardian.Factors.Phone.Providers.Twilio.Request.Replace.self)
    }
}

extension Auth0Contracts2.Guardian.Factors.Phone.Providers.Twilio {
    public enum Request {}
}

extension Auth0Contracts2.Guardian.Factors.Phone.Providers.Twilio.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var from: String?
        public var messagingServiceSid: String?
        public var authToken: String?
        public var sid: String?

        public init(from: String? = nil, messagingServiceSid: String? = nil, authToken: String? = nil, sid: String? = nil) {
            self.from = from
            self.messagingServiceSid = messagingServiceSid
            self.authToken = authToken
            self.sid = sid
        }
    }
}
