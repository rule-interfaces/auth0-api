public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListUserConnectedAccountsResponseContent: Hashable, Sendable, JSON.Coded {
        public var connectedAccounts: [Auth0.ConnectedAccount]
        public var next: String?

        public init(connectedAccounts: [Auth0.ConnectedAccount], next: String? = nil) {
            self.connectedAccounts = connectedAccounts
            self.next = next
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListUserEffectivePermissionsResponseContent: Hashable, Sendable, JSON.Coded {
        public var permissions: [Auth0.UserEffectivePermissionResponseContent]
        public var next: String?

        public init(permissions: [Auth0.UserEffectivePermissionResponseContent], next: String? = nil) {
            self.permissions = permissions
            self.next = next
        }
    }
}
