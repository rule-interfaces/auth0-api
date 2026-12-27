public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOrganizationClientsResponseContent: Hashable, Sendable, JSON.Coded {
        public var clients: [Auth0.OrganizationClient]
        public var next: String?

        public init(clients: [Auth0.OrganizationClient], next: String? = nil) {
            self.clients = clients
            self.next = next
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOrganizationGroupRolesResponseContent: Hashable, Sendable, JSON.Coded {
        public var roles: [Auth0.Role]
        public var next: String?

        public init(roles: [Auth0.Role], next: String? = nil) {
            self.roles = roles
            self.next = next
        }
    }
}
