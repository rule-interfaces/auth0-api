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
    public struct EventStreamCloudEventGroupRoleDeletedPreviousObject: Hashable, Sendable, JSON.Coded {
        public var group: Auth0.EventStreamCloudEventGroupRoleDeletedPreviousObjectGroup
        public var role: Auth0.EventStreamCloudEventGroupRoleDeletedPreviousObjectRole
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            group: Auth0.EventStreamCloudEventGroupRoleDeletedPreviousObjectGroup,
            role: Auth0.EventStreamCloudEventGroupRoleDeletedPreviousObjectRole,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.group = group
            self.role = role
            self.createdAt = createdAt
        }
    }
}
