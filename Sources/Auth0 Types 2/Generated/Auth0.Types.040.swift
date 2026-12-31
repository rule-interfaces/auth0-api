public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetGuardianFactorPhoneMessageTypesResponseContent: Hashable, Sendable, JSON.Coded {
        public var messageTypes: [Auth0.GetGuardianFactorPhoneMessageTypesResponseContent.MessageTypes]?

        public init(messageTypes: [Auth0.GetGuardianFactorPhoneMessageTypesResponseContent.MessageTypes]? = nil) {
            self.messageTypes = messageTypes
        }
    }
}

extension Auth0.GetGuardianFactorPhoneMessageTypesResponseContent.MessageTypes {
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

extension Auth0.GetGuardianFactorPhoneMessageTypesResponseContent {
    public enum MessageTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sms
        case voice
        case other(String)
    }
}
