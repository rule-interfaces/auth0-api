public import Auth0_Types_1
public import Auth0_Types_3
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventGroupMemberAddedObject: Hashable, Sendable, JSON.Coded {
        public var group: Auth0.EventStreamCloudEventGroupMemberAddedObjectGroup
        public var member: Auth0.EventStreamCloudEventGroupMemberAddedObjectMember

        public init(group: Auth0.EventStreamCloudEventGroupMemberAddedObjectGroup, member: Auth0.EventStreamCloudEventGroupMemberAddedObjectMember) {
            self.group = group
            self.member = member
        }
    }
}
