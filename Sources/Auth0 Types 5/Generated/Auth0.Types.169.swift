public import Auth0_Types_1
public import Auth0_Types_3
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventGroupMemberDeletedObject: Hashable, Sendable, JSON.Coded {
        public var group: Auth0.EventStreamCloudEventGroupMemberDeletedObjectGroup
        public var member: Auth0.EventStreamCloudEventGroupMemberDeletedObjectMember

        public init(group: Auth0.EventStreamCloudEventGroupMemberDeletedObjectGroup, member: Auth0.EventStreamCloudEventGroupMemberDeletedObjectMember) {
            self.group = group
            self.member = member
        }
    }
}
