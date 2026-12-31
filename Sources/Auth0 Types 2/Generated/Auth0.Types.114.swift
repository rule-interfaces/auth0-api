public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwilioProviderConfiguration: Hashable, Sendable, JSON.Coded {
        public var sid: String
        public var deliveryMethods: [Auth0.TwilioProviderConfiguration.DeliveryMethods]
        public var defaultFrom: String?
        public var mssid: String?

        public init(sid: String, deliveryMethods: [Auth0.TwilioProviderConfiguration.DeliveryMethods], defaultFrom: String? = nil, mssid: String? = nil) {
            self.sid = sid
            self.deliveryMethods = deliveryMethods
            self.defaultFrom = defaultFrom
            self.mssid = mssid
        }
    }
}

extension Auth0.TwilioProviderConfiguration.DeliveryMethods {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "voice": .voice
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .voice: "voice"
        case .other(let value): value
        }
    }
}

extension Auth0.TwilioProviderConfiguration {
    public enum DeliveryMethods: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case voice
        case other(String)
    }
}
