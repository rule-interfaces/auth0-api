public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBrandingColors: Hashable, Sendable, JSON.Coded {
        public var primary: String?
        public var pageBackground: Auth0.UpdateBrandingPageBackground?

        public init(primary: String? = nil, pageBackground: Auth0.UpdateBrandingPageBackground? = nil) {
            self.primary = primary
            self.pageBackground = pageBackground
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchClientGrantsResponseContent: Hashable, Sendable, JSON.Coded {
        public var clientGrants: [Auth0.ClientGrantResponseContent]
        public var next: String?

        public init(clientGrants: [Auth0.ClientGrantResponseContent], next: String? = nil) {
            self.clientGrants = clientGrants
            self.next = next
        }
    }
}
