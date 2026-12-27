public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAttributeProfileStrategyOverridesUserIdMapping: Hashable, Sendable, JSON.Coded {
        public var oidcMapping: Auth0.UserAttributeProfileStrategyOverridesUserIdMapping.OidcMapping?
        public var samlMapping: [String]?
        public var scimMapping: String?

        public init(oidcMapping: Auth0.UserAttributeProfileStrategyOverridesUserIdMapping.OidcMapping? = nil, samlMapping: [String]? = nil, scimMapping: String? = nil) {
            self.oidcMapping = oidcMapping
            self.samlMapping = samlMapping
            self.scimMapping = scimMapping
        }
    }
}

extension Auth0.UserAttributeProfileStrategyOverridesUserIdMapping.OidcMapping {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sub": .sub
            case "oid": .oid
            case "email": .email
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sub: "sub"
        case .oid: "oid"
        case .email: "email"
        case .other(let value): value
        }
    }
}

extension Auth0.UserAttributeProfileStrategyOverridesUserIdMapping {
    public enum OidcMapping: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sub
        case oid
        case email
        case other(String)
    }
}
