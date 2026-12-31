public import Auth0_Types_1
public import Auth0_Types_5
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListClientGrantOrganizationsPaginatedResponseContent: Hashable, Sendable, JSON.Coded {
        public var next: String?
        public var organizations: [Auth0.Organization]?

        public init(next: String? = nil, organizations: [Auth0.Organization]? = nil) {
            self.next = next
            self.organizations = organizations
        }
    }
}
