public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOrganizationGroupsResponseContent: Hashable, Sendable, JSON.Coded {
        public var groups: [Auth0.Group]
        public var next: String?

        public init(groups: [Auth0.Group], next: String? = nil) {
            self.groups = groups
            self.next = next
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationBranding: Hashable, Sendable, JSON.Coded {
        public var logoUrl: String?
        public var colors: Auth0.OrganizationBrandingColors?

        public init(logoUrl: String? = nil, colors: Auth0.OrganizationBrandingColors? = nil) {
            self.logoUrl = logoUrl
            self.colors = colors
        }
    }
}
