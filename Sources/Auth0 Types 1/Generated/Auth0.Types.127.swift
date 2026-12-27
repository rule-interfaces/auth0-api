public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionUpstreamAlias: Hashable, Sendable, JSON.Coded {
        public var alias: Auth0.ConnectionUpstreamAlias.Alias?

        public init(alias: Auth0.ConnectionUpstreamAlias.Alias? = nil) {
            self.alias = alias
        }
    }
}

extension Auth0.ConnectionUpstreamAlias.Alias {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "acr_values": .acrValues
            case "audience": .audience
            case "client_id": .clientId
            case "display": .display
            case "id_token_hint": .idTokenHint
            case "login_hint": .loginHint
            case "max_age": .maxAge
            case "prompt": .prompt
            case "resource": .resource
            case "response_mode": .responseMode
            case "response_type": .responseType
            case "ui_locales": .uiLocales
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .acrValues: "acr_values"
        case .audience: "audience"
        case .clientId: "client_id"
        case .display: "display"
        case .idTokenHint: "id_token_hint"
        case .loginHint: "login_hint"
        case .maxAge: "max_age"
        case .prompt: "prompt"
        case .resource: "resource"
        case .responseMode: "response_mode"
        case .responseType: "response_type"
        case .uiLocales: "ui_locales"
        case .other(let value): value
        }
    }
}

extension Auth0.ConnectionUpstreamAlias {
    public enum Alias: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case acrValues
        case audience
        case clientId
        case display
        case idTokenHint
        case loginHint
        case maxAge
        case prompt
        case resource
        case responseMode
        case responseType
        case uiLocales
        case other(String)
    }
}
