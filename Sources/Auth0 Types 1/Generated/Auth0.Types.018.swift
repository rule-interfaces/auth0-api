public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientTokenExchangeConfiguration: Hashable, Sendable, JSON.Coded {
        public var allowAnyProfileOfType: [Auth0.ClientTokenExchangeConfiguration.AllowAnyProfileOfType]?

        public init(allowAnyProfileOfType: [Auth0.ClientTokenExchangeConfiguration.AllowAnyProfileOfType]? = nil) {
            self.allowAnyProfileOfType = allowAnyProfileOfType
        }
    }
}

extension Auth0.ClientTokenExchangeConfiguration.AllowAnyProfileOfType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom_authentication": .customAuthentication
            case "on_behalf_of_token_exchange": .onBehalfOfTokenExchange
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customAuthentication: "custom_authentication"
        case .onBehalfOfTokenExchange: "on_behalf_of_token_exchange"
        case .other(let value): value
        }
    }
}

extension Auth0.ClientTokenExchangeConfiguration {
    public enum AllowAnyProfileOfType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customAuthentication
        case onBehalfOfTokenExchange
        case other(String)
    }
}
