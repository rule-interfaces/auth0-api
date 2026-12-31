public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventOrgConnectionAddedPreviousObject: Hashable, Sendable, JSON.Coded {
        public var organization: Auth0.EventStreamCloudEventOrgConnectionAddedPreviousObjectOrganization
        public var connection: Auth0.EventStreamCloudEventOrgConnectionAddedPreviousObjectConnection
        public var assignMembershipOnLogin: Bool?
        public var showAsButton: Bool?
        public var isSignupEnabled: Bool?
        public var isEnabled: Bool?
        public var organizationAccessLevel: Auth0.EventStreamCloudEventOrgConnectionAddedPreviousObjectOrganizationAccessLevel?
        public var organizationMemberAccessLevel: Auth0.EventStreamCloudEventOrgConnectionAddedPreviousObjectOrganizationMemberAccessLevel?

        public init(
            organization: Auth0.EventStreamCloudEventOrgConnectionAddedPreviousObjectOrganization,
            connection: Auth0.EventStreamCloudEventOrgConnectionAddedPreviousObjectConnection,
            assignMembershipOnLogin: Bool? = nil,
            showAsButton: Bool? = nil,
            isSignupEnabled: Bool? = nil,
            isEnabled: Bool? = nil,
            organizationAccessLevel: Auth0.EventStreamCloudEventOrgConnectionAddedPreviousObjectOrganizationAccessLevel? = nil,
            organizationMemberAccessLevel: Auth0.EventStreamCloudEventOrgConnectionAddedPreviousObjectOrganizationMemberAccessLevel? = nil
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
