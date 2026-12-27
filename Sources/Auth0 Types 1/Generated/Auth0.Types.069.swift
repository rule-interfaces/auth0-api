public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomProviderConfiguration: Hashable, Sendable, JSON.Coded {
        public var deliveryMethods: [Auth0.CustomProviderConfiguration.DeliveryMethods]

        public init(deliveryMethods: [Auth0.CustomProviderConfiguration.DeliveryMethods]) {
            self.deliveryMethods = deliveryMethods
        }
    }
}

extension Auth0.CustomProviderConfiguration.DeliveryMethods {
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

extension Auth0.CustomProviderConfiguration {
    public enum DeliveryMethods: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case voice
        case other(String)
    }
}
