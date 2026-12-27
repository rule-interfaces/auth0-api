import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_2
public import JSON

extension Auth0.Path.Experimentation.FeatureFlags.Item {
    public struct VariationsStep: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
        package let vid: String
    }
}

extension Auth0.Path.Experimentation.FeatureFlags.Item {
    public func variations(_ vid: String) -> Auth0.Path.Experimentation.FeatureFlags.Item.VariationsStep { .init(contract: contract, id: id, vid: vid) }
}

extension Auth0.Path.Experimentation.FeatureFlags.Item.VariationsStep {
    public func get() async throws(Auth0.Failure) -> Auth0.GetVariationResponseContent { try await self.contract.experimentation.featureFlags.variations.get(id: self.id, vid: self.vid) }

    public func update(name: String? = nil, description: String? = nil, overrides: [String: JSON]? = nil) async throws(Auth0.Failure) -> Auth0.UpdateVariationResponseContent {
        try await self.contract.experimentation.featureFlags.variations.update(
            id: self.id,
            vid: self.vid,
            Auth0Contracts2.Experimentation.FeatureFlags.Variations.Request.Update(name: name, description: description, overrides: overrides)
        )
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.experimentation.featureFlags.variations.delete(id: self.id, vid: self.vid) }
}
