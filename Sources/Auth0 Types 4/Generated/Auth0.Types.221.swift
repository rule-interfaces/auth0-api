public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventOrgConnectionUpdatedPreviousObject: Hashable, Sendable, JSON.Coded {
        public var organization: Auth0.EventStreamCloudEventOrgConnectionUpdatedPreviousObjectOrganization
        public var connection: Auth0.EventStreamCloudEventOrgConnectionUpdatedPreviousObjectConnection
        public var assignMembershipOnLogin: Bool?
        public var showAsButton: Bool?
        public var isSignupEnabled: Bool?
        public var isEnabled: Bool?
        public var organizationAccessLevel: Auth0.EventStreamCloudEventOrgConnectionUpdatedPreviousObjectOrganizationAccessLevel?
        public var organizationMemberAccessLevel: Auth0.EventStreamCloudEventOrgConnectionUpdatedPreviousObjectOrganizationMemberAccessLevel?

        public init(
            organization: Auth0.EventStreamCloudEventOrgConnectionUpdatedPreviousObjectOrganization,
            connection: Auth0.EventStreamCloudEventOrgConnectionUpdatedPreviousObjectConnection,
            assignMembershipOnLogin: Bool? = nil,
            showAsButton: Bool? = nil,
            isSignupEnabled: Bool? = nil,
            isEnabled: Bool? = nil,
            organizationAccessLevel: Auth0.EventStreamCloudEventOrgConnectionUpdatedPreviousObjectOrganizationAccessLevel? = nil,
            organizationMemberAccessLevel: Auth0.EventStreamCloudEventOrgConnectionUpdatedPreviousObjectOrganizationMemberAccessLevel? = nil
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
