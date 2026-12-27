public import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path {
    public struct Prompts: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path {
    public var prompts: Auth0.Path.Prompts { .init(contract: contract) }
}

extension Auth0.Path.Prompts {
    public func get() async throws(Auth0.Failure) -> Auth0.GetSettingsResponseContent { try await self.contract.prompts.get() }

    public func update(
        universalLoginExperience: Auth0Contracts3.Prompts.Request.Update.UniversalLoginExperience? = nil,
        identifierFirst: Bool? = nil,
        webauthnPlatformFirstFactor: Bool? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateSettingsResponseContent {
        try await self.contract.prompts.update(
            Auth0Contracts3.Prompts.Request.Update(universalLoginExperience: universalLoginExperience, identifierFirst: identifierFirst, webauthnPlatformFirstFactor: webauthnPlatformFirstFactor)
        )
    }
}
