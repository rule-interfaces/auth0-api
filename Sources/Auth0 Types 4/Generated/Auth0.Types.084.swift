public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListUserRoleSourceGroupsResponseContent: Hashable, Sendable, JSON.Coded {
        public var groups: [Auth0.Group]
        public var next: String?

        public init(groups: [Auth0.Group], next: String? = nil) {
            self.groups = groups
            self.next = next
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListUserEffectiveRolesResponseContent: Hashable, Sendable, JSON.Coded {
        public var roles: [Auth0.UserEffectiveRole]
        public var next: String?

        public init(roles: [Auth0.UserEffectiveRole], next: String? = nil) {
            self.roles = roles
            self.next = next
        }
    }
}
