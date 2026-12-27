public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventOrgConnectionAddedObject: Hashable, Sendable, JSON.Coded {
        public var organization: Auth0.EventStreamCloudEventOrgConnectionAddedObjectOrganization
        public var connection: Auth0.EventStreamCloudEventOrgConnectionAddedObjectConnection
        public var assignMembershipOnLogin: Bool?
        public var showAsButton: Bool?
        public var isSignupEnabled: Bool?
        public var isEnabled: Bool?
        public var organizationAccessLevel: Auth0.EventStreamCloudEventOrgConnectionAddedObjectOrganizationAccessLevel?
        public var organizationMemberAccessLevel: Auth0.EventStreamCloudEventOrgConnectionAddedObjectOrganizationMemberAccessLevel?

        public init(
            organization: Auth0.EventStreamCloudEventOrgConnectionAddedObjectOrganization,
            connection: Auth0.EventStreamCloudEventOrgConnectionAddedObjectConnection,
            assignMembershipOnLogin: Bool? = nil,
            showAsButton: Bool? = nil,
            isSignupEnabled: Bool? = nil,
            isEnabled: Bool? = nil,
            organizationAccessLevel: Auth0.EventStreamCloudEventOrgConnectionAddedObjectOrganizationAccessLevel? = nil,
            organizationMemberAccessLevel: Auth0.EventStreamCloudEventOrgConnectionAddedObjectOrganizationMemberAccessLevel? = nil
        ) {
            self.organization = organization
            self.connection = connection
            self.assignMembershipOnLogin = assignMembershipOnLogin
            self.showAsButton = showAsButton
            self.isSignupEnabled = isSignupEnabled
            self.isEnabled = isEnabled
            self.organizationAccessLevel = organizationAccessLevel
            self.organizationMemberAccessLevel = organizationMemberAccessLevel
        }
    }
}
