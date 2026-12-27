public import Auth0_Types_1
public import Auth0_Types_3
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionProfileProvisioning: Hashable, Sendable, JSON.Coded {
        public var scim: Auth0.ConnectionProfileProvisioningScim?
        public var googleWorkspace: Auth0.ConnectionProfileProvisioningGoogleWorkspace?

        public init(scim: Auth0.ConnectionProfileProvisioningScim? = nil, googleWorkspace: Auth0.ConnectionProfileProvisioningGoogleWorkspace? = nil) {
            self.scim = scim
            self.googleWorkspace = googleWorkspace
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetConnectionEnabledClientsResponseContent: Hashable, Sendable, JSON.Coded {
        public var clients: [Auth0.ConnectionEnabledClient]
        public var next: String?
        @Rest
        public var additional: [String: JSON]

        public init(clients: [Auth0.ConnectionEnabledClient], next: String? = nil, additional: [String: JSON] = [:]) {
            self.clients = clients
            self.next = next
            self.additional = additional
        }
    }
}
