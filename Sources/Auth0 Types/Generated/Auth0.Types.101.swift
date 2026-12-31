public import Auth0_Types_1
public import Auth0_Types_5
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCustomDomainsPaginatedResponseContent: Hashable, Sendable, JSON.Coded {
        public var customDomains: [Auth0.CustomDomain]
        public var next: String?

        public init(customDomains: [Auth0.CustomDomain], next: String? = nil) {
            self.customDomains = customDomains
            self.next = next
        }
    }
}
