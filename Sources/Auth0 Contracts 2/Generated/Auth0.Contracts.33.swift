public import Auth0_Types
public import Auth0_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts2.Guardian.Factors.Phone {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MessageTypes: MessageTypes.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Auth0.Failure) -> Auth0.GetGuardianFactorPhoneMessageTypesResponseContent
            func replace(_ request: Auth0Contracts2.Guardian.Factors.Phone.MessageTypes.Request.Replace) async throws(Auth0.Failure) -> Auth0.SetGuardianFactorPhoneMessageTypesResponseContent
        }
    }
}

extension Auth0Contracts2.Guardian.Factors.Phone.MessageTypes: HTTP.Interface {}

extension Auth0Contracts2.Guardian.Factors.Phone.MessageTypes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/guardian/factors/phone/message-types"
    }
}

extension Auth0Contracts2.Guardian.Factors.Phone.MessageTypes.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/guardian/factors/phone/message-types"
        HTTP.Body.json(Auth0Contracts2.Guardian.Factors.Phone.MessageTypes.Request.Replace.self)
    }
}

extension Auth0Contracts2.Guardian.Factors.Phone.MessageTypes {
    public enum Request {}
}

extension Auth0Contracts2.Guardian.Factors.Phone.MessageTypes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var messageTypes: [Auth0Contracts2.Guardian.Factors.Phone.MessageTypes.Request.Replace.MessageTypes]

        public init(messageTypes: [Auth0Contracts2.Guardian.Factors.Phone.MessageTypes.Request.Replace.MessageTypes]) {
            self.messageTypes = messageTypes
        }
    }
}

extension Auth0Contracts2.Guardian.Factors.Phone.MessageTypes.Request.Replace.MessageTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sms": .sms
            case "voice": .voice
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sms: "sms"
        case .voice: "voice"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts2.Guardian.Factors.Phone.MessageTypes.Request.Replace {
    public enum MessageTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sms
        case voice
        case other(String)
    }
}
