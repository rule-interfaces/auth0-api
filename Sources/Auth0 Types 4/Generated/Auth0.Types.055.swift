public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationClient: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var useForMemberAccess: Bool
        public var client: Auth0.OrganizationClientMetadata

        public init(clientId: String, useForMemberAccess: Bool, client: Auth0.OrganizationClientMetadata) {
            self.clientId = clientId
            self.useForMemberAccess = useForMemberAccess
            self.client = client
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetOrganizationClientResponseContent: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var useForMemberAccess: Bool
        public var client: Auth0.OrganizationClientMetadata

        public init(clientId: String, useForMemberAccess: Bool, client: Auth0.OrganizationClientMetadata) {
            self.clientId = clientId
            self.useForMemberAccess = useForMemberAccess
            self.client = client
        }
    }
}
