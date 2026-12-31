public import Auth0_Types_1
public import Auth0_Types_5
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchOrganizationsPaginatedResponseContent: Hashable, Sendable, JSON.Coded {
        public var organizations: [Auth0.SearchOrganization]
        public var next: String?

        public init(organizations: [Auth0.SearchOrganization], next: String? = nil) {
            self.organizations = organizations
            self.next = next
        }
    }
}
