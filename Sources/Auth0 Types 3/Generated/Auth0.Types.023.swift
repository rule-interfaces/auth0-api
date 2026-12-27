public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateOrganizationAllConnectionResponseContent: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var organizationConnectionName: String?
        public var assignMembershipOnLogin: Bool?
        public var showAsButton: Bool?
        public var isSignupEnabled: Bool?
        public var organizationAccessLevel: Auth0.CreateOrganizationAllConnectionResponseContent.OrganizationAccessLevel?
        public var organizationMemberAccessLevel: Auth0.CreateOrganizationAllConnectionResponseContent.OrganizationMemberAccessLevel?
        public var isEnabled: Bool?
        public var connection: Auth0.OrganizationConnectionInformation?

        public init(
            connectionId: String,
            organizationConnectionName: String? = nil,
            assignMembershipOnLogin: Bool? = nil,
            showAsButton: Bool? = nil,
            isSignupEnabled: Bool? = nil,
            organizationAccessLevel: Auth0.CreateOrganizationAllConnectionResponseContent.OrganizationAccessLevel? = nil,
            organizationMemberAccessLevel: Auth0.CreateOrganizationAllConnectionResponseContent.OrganizationMemberAccessLevel? = nil,
            isEnabled: Bool? = nil,
            connection: Auth0.OrganizationConnectionInformation? = nil
        ) {
            self.connectionId = connectionId
            self.organizationConnectionName = organizationConnectionName
            self.assignMembershipOnLogin = assignMembershipOnLogin
            self.showAsButton = showAsButton
            self.isSignupEnabled = isSignupEnabled
            self.organizationAccessLevel = organizationAccessLevel
            self.organizationMemberAccessLevel = organizationMemberAccessLevel
            self.isEnabled = isEnabled
            self.connection = connection
        }
    }
}

extension Auth0.CreateOrganizationAllConnectionResponseContent.OrganizationAccessLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "readonly": .readonly
            case "limited": .limited
            case "full": .full
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .readonly: "readonly"
        case .limited: "limited"
        case .full: "full"
        case .other(let value): value
        }
    }
}

extension Auth0.CreateOrganizationAllConnectionResponseContent.OrganizationMemberAccessLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "readonly": .readonly
            case "limited": .limited
            case "full": .full
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .readonly: "readonly"
        case .limited: "limited"
        case .full: "full"
        case .other(let value): value
        }
    }
}

extension Auth0.CreateOrganizationAllConnectionResponseContent {
    public enum OrganizationAccessLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case readonly
        case limited
        case full
        case other(String)
    }
}

extension Auth0.CreateOrganizationAllConnectionResponseContent {
    public enum OrganizationMemberAccessLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case readonly
        case limited
        case full
        case other(String)
    }
}
