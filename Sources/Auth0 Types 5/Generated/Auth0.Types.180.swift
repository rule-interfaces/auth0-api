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
    public struct EventStreamCloudEventOrgGroupRoleDeletedPreviousObject: Hashable, Sendable, JSON.Coded {
        public var organization: Auth0.EventStreamCloudEventOrgGroupRoleDeletedPreviousObjectOrganization
        public var role: Auth0.EventStreamCloudEventOrgGroupRoleDeletedPreviousObjectRole
        public var group: Auth0.EventStreamCloudEventOrgGroupRoleDeletedPreviousObjectGroup
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            organization: Auth0.EventStreamCloudEventOrgGroupRoleDeletedPreviousObjectOrganization,
            role: Auth0.EventStreamCloudEventOrgGroupRoleDeletedPreviousObjectRole,
            group: Auth0.EventStreamCloudEventOrgGroupRoleDeletedPreviousObjectGroup,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.organization = organization
            self.role = role
            self.group = group
            self.createdAt = createdAt
        }
    }
}
