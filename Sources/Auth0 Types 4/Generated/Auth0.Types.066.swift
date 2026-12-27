public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AculFilters: Hashable, Sendable, JSON.Coded {
        public var matchType: Auth0.AculFilters.MatchType?
        public var clients: [Auth0.AculClientFilter]?
        public var organizations: [Auth0.AculOrganizationFilter]?
        public var domains: [Auth0.AculDomainFilter]?

        public init(
            matchType: Auth0.AculFilters.MatchType? = nil,
            clients: [Auth0.AculClientFilter]? = nil,
            organizations: [Auth0.AculOrganizationFilter]? = nil,
            domains: [Auth0.AculDomainFilter]? = nil
        ) {
            self.matchType = matchType
            self.clients = clients
            self.organizations = organizations
            self.domains = domains
        }
    }
}

extension Auth0.AculFilters.MatchType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "includes_any": .includesAny
            case "excludes_any": .excludesAny
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .includesAny: "includes_any"
        case .excludesAny: "excludes_any"
        case .other(let value): value
        }
    }
}

extension Auth0.AculFilters {
    public enum MatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case includesAny
        case excludesAny
        case other(String)
    }
}
