public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenantSettingsCountryCodesResponse: Hashable, Sendable, JSON.Coded {
        public var list: [String]?
        public var mode: Auth0.TenantSettingsCountryCodesResponse.Mode?

        public init(list: [String]? = nil, mode: Auth0.TenantSettingsCountryCodesResponse.Mode? = nil) {
            self.list = list
            self.mode = mode
        }
    }
}

extension Auth0.TenantSettingsCountryCodesResponse.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "deny": .deny
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .deny: "deny"
        case .other(let value): value
        }
    }
}

extension Auth0.TenantSettingsCountryCodesResponse {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case other(String)
    }
}
