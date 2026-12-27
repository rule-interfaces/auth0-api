import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_4
public import JSON

extension Auth0.Path.Experimentation.FeatureFlags.Item {
    public struct Variations: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.Experimentation.FeatureFlags.Item {
    public var variations: Auth0.Path.Experimentation.FeatureFlags.Item.Variations { .init(contract: contract, id: id) }
}

extension Auth0.Path.Experimentation.FeatureFlags.Item.Variations {
    public func list() async throws(Auth0.Failure) -> Auth0.ListVariationsResponseContent { try await self.contract.experimentation.featureFlags.variations.list(id: self.id) }

    public func create(name: String, overrides: [String: JSON], description: String? = nil) async throws(Auth0.Failure) -> Auth0.CreateVariationResponseContent {
        try await self.contract.experimentation.featureFlags.variations.create(
            id: self.id,
            Auth0Contracts2.Experimentation.FeatureFlags.Variations.Request.Create(name: name, overrides: overrides, description: description)
        )
    }
}
