public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOrganizationDiscoveryDomainByNameResponseContent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var domain: String
        public var status: Auth0.GetOrganizationDiscoveryDomainByNameResponseContent.Status
        public var verificationTxt: String
        public var verificationHost: String
        public var useForOrganizationDiscovery: Bool?

        public init(
            id: String,
            domain: String,
            status: Auth0.GetOrganizationDiscoveryDomainByNameResponseContent.Status,
            verificationTxt: String,
            verificationHost: String,
            useForOrganizationDiscovery: Bool? = nil
        ) {
            self.id = id
            self.domain = domain
            self.status = status
            self.verificationTxt = verificationTxt
            self.verificationHost = verificationHost
            self.useForOrganizationDiscovery = useForOrganizationDiscovery
        }
    }
}

extension Auth0.GetOrganizationDiscoveryDomainByNameResponseContent.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "verified": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .verified: "verified"
        case .other(let value): value
        }
    }
}

extension Auth0.GetOrganizationDiscoveryDomainByNameResponseContent {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case verified
        case other(String)
    }
}
