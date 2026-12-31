public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfServiceProfileSsoTicketIdpInitiatedOptions: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var clientId: String?
        public var clientProtocol: Auth0.SelfServiceProfileSsoTicketIdpInitiatedOptions.ClientProtocol?
        public var clientAuthorizequery: String?

        public init(enabled: Bool? = nil, clientId: String? = nil, clientProtocol: Auth0.SelfServiceProfileSsoTicketIdpInitiatedOptions.ClientProtocol? = nil, clientAuthorizequery: String? = nil) {
            self.enabled = enabled
            self.clientId = clientId
            self.clientProtocol = clientProtocol
            self.clientAuthorizequery = clientAuthorizequery
        }
    }
}

extension Auth0.SelfServiceProfileSsoTicketIdpInitiatedOptions.ClientProtocol {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "samlp": .samlp
            case "wsfed": .wsfed
            case "oauth2": .oauth2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .samlp: "samlp"
        case .wsfed: "wsfed"
        case .oauth2: "oauth2"
        case .other(let value): value
        }
    }
}

extension Auth0.SelfServiceProfileSsoTicketIdpInitiatedOptions {
    public enum ClientProtocol: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case samlp
        case wsfed
        case oauth2
        case other(String)
    }
}
