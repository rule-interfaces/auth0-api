import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_3
public import Auth0_Types_5

extension Auth0.Path {
    public struct RateLimitPolicies: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var rateLimitPolicies: Auth0.Path.RateLimitPolicies { .init(contract: contract) }
}

extension Auth0.Path.RateLimitPolicies {
    public func list(
        resource: String? = nil,
        consumer: String? = nil,
        consumerSelector: String? = nil,
        take: Int64? = nil,
        from: String? = nil
    ) async throws(Auth0.Failure) -> Auth0.ListRateLimitPoliciesPaginatedResponseContent {
        try await self.contract.rateLimitPolicies.list(
            Auth0Contracts3.RateLimitPolicies.Request.ListQuery(resource: resource, consumer: consumer, consumerSelector: consumerSelector, take: take, from: from)
        )
    }

    public func create(consumerSelector: String, configuration: Auth0.RateLimitPolicyConfiguration) async throws(Auth0.Failure) -> Auth0.CreateRateLimitPolicyResponseContent {
        try await self.contract.rateLimitPolicies.create(Auth0Contracts3.RateLimitPolicies.Request.Create(consumerSelector: consumerSelector, configuration: configuration))
    }
}
