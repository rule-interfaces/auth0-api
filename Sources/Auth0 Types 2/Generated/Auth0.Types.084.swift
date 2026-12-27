public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PermissionRequestPayload: Hashable, Sendable, JSON.Coded {
        public var resourceServerIdentifier: String
        public var permissionName: String

        public init(resourceServerIdentifier: String, permissionName: String) {
            self.resourceServerIdentifier = resourceServerIdentifier
            self.permissionName = permissionName
        }
    }
}
