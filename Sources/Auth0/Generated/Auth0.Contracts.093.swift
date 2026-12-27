public import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_2
public import Auth0_Types_3
public import Auth0_Types_5

extension Auth0.Path.Experimentation {
    public struct FeatureFlags: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Experimentation {
    public var featureFlags: Auth0.Path.Experimentation.FeatureFlags { .init(contract: contract) }
}

extension Auth0.Path.Experimentation.FeatureFlags {
    public func list(
        from: String? = nil,
        take: Int64? = nil,
        type: Auth0Contracts2.Experimentation.FeatureFlags.Request.ListQuery.TypeValue? = nil,
        status: Auth0Contracts2.Experimentation.FeatureFlags.Request.ListQuery.Status? = nil
    ) async throws(Auth0.Failure) -> Auth0.ListFeatureFlagsResponseContent {
        try await self.contract.experimentation.featureFlags.list(Auth0Contracts2.Experimentation.FeatureFlags.Request.ListQuery(from: from, take: take, type: type, status: status))
    }

    public func create(name: String, parameters: [String: Auth0.FeatureFlagConfigParam], description: String? = nil) async throws(Auth0.Failure) -> Auth0.CreateFeatureFlagResponseContent {
        try await self.contract.experimentation.featureFlags.create(Auth0Contracts2.Experimentation.FeatureFlags.Request.Create(name: name, parameters: parameters, description: description))
    }
}
