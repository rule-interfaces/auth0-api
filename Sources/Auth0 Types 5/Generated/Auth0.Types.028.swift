public import Auth0_Types_1
public import Auth0_Types_3
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListDirectoryProvisioningsResponseContent: Hashable, Sendable, JSON.Coded {
        public var directoryProvisionings: [Auth0.DirectoryProvisioning]
        public var next: String?

        public init(directoryProvisionings: [Auth0.DirectoryProvisioning], next: String? = nil) {
            self.directoryProvisionings = directoryProvisionings
            self.next = next
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSCIMConfigurationsResponseContent: Hashable, Sendable, JSON.Coded {
        public var scimConfigurations: [Auth0.ScimConfiguration]
        public var next: String?

        public init(scimConfigurations: [Auth0.ScimConfiguration], next: String? = nil) {
            self.scimConfigurations = scimConfigurations
            self.next = next
        }
    }
}
