public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CredentialId: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionProfileProvisioningGoogleWorkspace: Hashable, Sendable, JSON.Coded {
        public var syncUsers: Bool

        public init(syncUsers: Bool) {
            self.syncUsers = syncUsers
        }
    }
}
