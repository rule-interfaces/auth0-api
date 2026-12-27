public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetGroupMembersResponseContent: Hashable, Sendable, JSON.Coded {
        public var members: [Auth0.GroupMember]
        public var next: String?

        public init(members: [Auth0.GroupMember], next: String? = nil) {
            self.members = members
            self.next = next
        }
    }
}
