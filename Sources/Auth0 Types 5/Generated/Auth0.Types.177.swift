public import Auth0_Types_1
public import Auth0_Types_2
public import Auth0_Types_4
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventOrgGroupRoleAssignedObject: Hashable, Sendable, JSON.Coded {
        public var organization: Auth0.EventStreamCloudEventOrgGroupRoleAssignedObjectOrganization
        public var role: Auth0.EventStreamCloudEventOrgGroupRoleAssignedObjectRole
        public var group: Auth0.EventStreamCloudEventOrgGroupRoleAssignedObjectGroup
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            organization: Auth0.EventStreamCloudEventOrgGroupRoleAssignedObjectOrganization,
            role: Auth0.EventStreamCloudEventOrgGroupRoleAssignedObjectRole,
            group: Auth0.EventStreamCloudEventOrgGroupRoleAssignedObjectGroup,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.organization = organization
            self.role = role
            self.group = group
            self.createdAt = createdAt
        }
    }
}
