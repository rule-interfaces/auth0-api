public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOrganizationByNameResponseContent: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var displayName: String?
        public var branding: Auth0.OrganizationBranding?
        public var metadata: [String: String?]?
        public var tokenQuota: Auth0.TokenQuota?
        public var thirdPartyClientAccess: Auth0.GetOrganizationByNameResponseContent.ThirdPartyClientAccess?
        public var isAppEntitlementActive: Bool?
        public var client: Auth0.OrganizationClientAssociation?
        @Rest
        public var additional: [String: JSON]

        public init(
            id: String? = nil,
            name: String? = nil,
            displayName: String? = nil,
            branding: Auth0.OrganizationBranding? = nil,
            metadata: [String: String?]? = nil,
            tokenQuota: Auth0.TokenQuota? = nil,
            thirdPartyClientAccess: Auth0.GetOrganizationByNameResponseContent.ThirdPartyClientAccess? = nil,
            isAppEntitlementActive: Bool? = nil,
            client: Auth0.OrganizationClientAssociation? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.id = id
            self.name = name
            self.displayName = displayName
            self.branding = branding
            self.metadata = metadata
            self.tokenQuota = tokenQuota
            self.thirdPartyClientAccess = thirdPartyClientAccess
            self.isAppEntitlementActive = isAppEntitlementActive
            self.client = client
            self.additional = additional
        }
    }
}

extension Auth0.GetOrganizationByNameResponseContent.ThirdPartyClientAccess {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "allow": .allow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .allow: "allow"
        case .other(let value): value
        }
    }
}

extension Auth0.GetOrganizationByNameResponseContent {
    public enum ThirdPartyClientAccess: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case allow
        case other(String)
    }
}
