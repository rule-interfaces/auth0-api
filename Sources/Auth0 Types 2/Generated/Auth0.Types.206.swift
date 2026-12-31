public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserPermissionSchema: Hashable, Sendable, JSON.Coded {
        public var sources: JSON?
        public var resourceServerIdentifier: String?
        public var permissionName: String?
        public var resourceServerName: String?
        public var description: String?

        public init(sources: JSON? = nil, resourceServerIdentifier: String? = nil, permissionName: String? = nil, resourceServerName: String? = nil, description: String? = nil) {
            self.sources = sources
            self.resourceServerIdentifier = resourceServerIdentifier
            self.permissionName = permissionName
            self.resourceServerName = resourceServerName
            self.description = description
        }
    }
}
