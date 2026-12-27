import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_4

extension Auth0.Path.RateLimitPolicies {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.RateLimitPolicies {
    public func callAsFunction(_ id: String) -> Auth0.Path.RateLimitPolicies.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.RateLimitPolicies.Item {
    public func get() async throws(Auth0.Failure) -> Auth0.GetRateLimitPolicyResponseContent { try await self.contract.rateLimitPolicies.get(id: self.id) }

    public func update(configuration: Auth0.PatchRateLimitPolicyConfigurationRequestContent) async throws(Auth0.Failure) -> Auth0.UpdateRateLimitPolicyResponseContent {
        try await self.contract.rateLimitPolicies.update(id: self.id, Auth0Contracts3.RateLimitPolicies.Request.Update(configuration: configuration))
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.rateLimitPolicies.delete(id: self.id) }
}
