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
    public struct EventStreamCloudEventGroupRoleDeletedObject: Hashable, Sendable, JSON.Coded {
        public var group: Auth0.EventStreamCloudEventGroupRoleDeletedObjectGroup
        public var role: Auth0.EventStreamCloudEventGroupRoleDeletedObjectRole
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            group: Auth0.EventStreamCloudEventGroupRoleDeletedObjectGroup,
            role: Auth0.EventStreamCloudEventGroupRoleDeletedObjectRole,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.group = group
            self.role = role
            self.deletedAt = deletedAt
        }
    }
}
