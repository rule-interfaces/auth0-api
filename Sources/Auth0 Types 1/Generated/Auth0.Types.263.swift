public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventConnectionCreatedPreviousObject2OptionsIdpinitiated: Hashable, Sendable, JSON.Coded {
        public var clientAuthorizequery: String?
        public var clientId: String?
        public var clientProtocol: Auth0.EventStreamCloudEventConnectionCreatedPreviousObject2OptionsIdpinitiated.ClientProtocol?
        public var enabled: Bool?

        public init(
            clientAuthorizequery: String? = nil,
            clientId: String? = nil,
            clientProtocol: Auth0.EventStreamCloudEventConnectionCreatedPreviousObject2OptionsIdpinitiated.ClientProtocol? = nil,
            enabled: Bool? = nil
        ) {
            self.clientAuthorizequery = clientAuthorizequery
            self.clientId = clientId
            self.clientProtocol = clientProtocol
            self.enabled = enabled
        }
    }
}

extension Auth0.EventStreamCloudEventConnectionCreatedPreviousObject2OptionsIdpinitiated.ClientProtocol {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "oidc": .oidc
            case "samlp": .samlp
            case "wsfed": .wsfed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oidc: "oidc"
        case .samlp: "samlp"
        case .wsfed: "wsfed"
        case .other(let value): value
        }
    }
}

extension Auth0.EventStreamCloudEventConnectionCreatedPreviousObject2OptionsIdpinitiated {
    public enum ClientProtocol: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oidc
        case samlp
        case wsfed
        case other(String)
    }
}
