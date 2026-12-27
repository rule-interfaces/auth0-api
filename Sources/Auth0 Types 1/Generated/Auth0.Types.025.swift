public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDirectorySynchronizationResponseContent: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var synchronizationId: String
        public var status: String

        public init(connectionId: String, synchronizationId: String, status: String) {
            self.connectionId = connectionId
            self.synchronizationId = synchronizationId
            self.status = status
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectoryProvisioningMappingItem: Hashable, Sendable, JSON.Coded {
        public var auth0: String
        public var idp: String

        public init(auth0: String, idp: String) {
            self.auth0 = auth0
            self.idp = idp
        }
    }
}
