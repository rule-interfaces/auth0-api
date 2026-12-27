public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDirectoryProvisioningDefaultMappingResponseContent: Hashable, Sendable, JSON.Coded {
        public var mapping: [Auth0.DirectoryProvisioningMappingItem]?

        public init(mapping: [Auth0.DirectoryProvisioningMappingItem]? = nil) {
            self.mapping = mapping
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSynchronizedGroupsResponseContent: Hashable, Sendable, JSON.Coded {
        public var groups: [Auth0.SynchronizedGroupPayload]
        public var next: String?

        public init(groups: [Auth0.SynchronizedGroupPayload], next: String? = nil) {
            self.groups = groups
            self.next = next
        }
    }
}
