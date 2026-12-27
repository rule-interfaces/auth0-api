public import Auth0_Types_1
public import Auth0_Types_3
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventGroupMemberDeletedPreviousObject: Hashable, Sendable, JSON.Coded {
        public var group: Auth0.EventStreamCloudEventGroupMemberDeletedPreviousObjectGroup
        public var member: Auth0.EventStreamCloudEventGroupMemberDeletedPreviousObjectMember

        public init(group: Auth0.EventStreamCloudEventGroupMemberDeletedPreviousObjectGroup, member: Auth0.EventStreamCloudEventGroupMemberDeletedPreviousObjectMember) {
            self.group = group
            self.member = member
        }
    }
}
