public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPhoneProviderProtectionResponseContent: Hashable, Sendable, JSON.Coded {
        public var type: Auth0.GetPhoneProviderProtectionResponseContent.TypeValue
        @Rest
        public var additional: [String: JSON]

        public init(type: Auth0.GetPhoneProviderProtectionResponseContent.TypeValue, additional: [String: JSON] = [:]) {
            self.type = type
            self.additional = additional
        }
    }
}

extension Auth0.GetPhoneProviderProtectionResponseContent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exponential": .exponential
            case "default": .`default`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exponential: "exponential"
        case .`default`: "default"
        case .other(let value): value
        }
    }
}

extension Auth0.GetPhoneProviderProtectionResponseContent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exponential
        case `default`
        case other(String)
    }
}
