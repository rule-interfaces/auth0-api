public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOrganizationRoleMembersResponseContent: Hashable, Sendable, JSON.Coded {
        public var members: [Auth0.RoleMember]
        public var next: String?

        public init(members: [Auth0.RoleMember], next: String? = nil) {
            self.members = members
            self.next = next
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOrganizationRoleGroupsResponseContent: Hashable, Sendable, JSON.Coded {
        public var groups: [Auth0.RoleGroup]
        public var next: String?

        public init(groups: [Auth0.RoleGroup], next: String? = nil) {
            self.groups = groups
            self.next = next
        }
    }
}
