public import Auth0_Types_1
public import Auth0_Types_3
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamCloudEventGroupMemberAddedPreviousObject: Hashable, Sendable, JSON.Coded {
        public var group: Auth0.EventStreamCloudEventGroupMemberAddedPreviousObjectGroup
        public var member: Auth0.EventStreamCloudEventGroupMemberAddedPreviousObjectMember

        public init(group: Auth0.EventStreamCloudEventGroupMemberAddedPreviousObjectGroup, member: Auth0.EventStreamCloudEventGroupMemberAddedPreviousObjectMember) {
            self.group = group
            self.member = member
        }
    }
}
