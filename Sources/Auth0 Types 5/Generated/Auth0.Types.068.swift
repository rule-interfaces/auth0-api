public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListUserEffectivePermissionRoleSourcesResponseContent: Hashable, Sendable, JSON.Coded {
        public var roles: [Auth0.UserEffectivePermissionRoleSourceResponseContent]
        public var next: String?

        public init(roles: [Auth0.UserEffectivePermissionRoleSourceResponseContent], next: String? = nil) {
            self.roles = roles
            self.next = next
        }
    }
}
