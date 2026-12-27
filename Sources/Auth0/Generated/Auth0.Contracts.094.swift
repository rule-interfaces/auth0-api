public import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_4

extension Auth0.Path.Experimentation.FeatureFlags {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Experimentation.FeatureFlags {
    public func callAsFunction(_ id: String) -> Auth0.Path.Experimentation.FeatureFlags.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.Experimentation.FeatureFlags.Item {
    public func get() async throws(Auth0.Failure) -> Auth0.GetFeatureFlagResponseContent { try await self.contract.experimentation.featureFlags.get(id: self.id) }

    public func update(
        name: String? = nil,
        description: String? = nil,
        parameters: [String: Auth0.FeatureFlagConfigParam]? = nil,
        status: Auth0Contracts2.Experimentation.FeatureFlags.Request.Update.Status? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateFeatureFlagResponseContent {
        try await self.contract.experimentation.featureFlags.update(
            id: self.id,
            Auth0Contracts2.Experimentation.FeatureFlags.Request.Update(name: name, description: description, parameters: parameters, status: status)
        )
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.experimentation.featureFlags.delete(id: self.id) }
}
