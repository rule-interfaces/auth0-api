public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListRateLimitPoliciesPaginatedResponseContent: Hashable, Sendable, JSON.Coded {
        public var rateLimitPolicies: [Auth0.RateLimitPolicy]?
        public var next: String?

        public init(rateLimitPolicies: [Auth0.RateLimitPolicy]? = nil, next: String? = nil) {
            self.rateLimitPolicies = rateLimitPolicies
            self.next = next
        }
    }
}
