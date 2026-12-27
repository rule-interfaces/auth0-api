import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_5
public import Auth0_Types_6

extension Auth0.Path.VerifiableCredentials.Verification.Templates {
    public struct Item: Sendable {
        package let contract: Auth0Contracts.API
        package let id: String
    }
}

extension Auth0.Path.VerifiableCredentials.Verification.Templates {
    public func callAsFunction(_ id: String) -> Auth0.Path.VerifiableCredentials.Verification.Templates.Item { .init(contract: contract, id: id) }
}

extension Auth0.Path.VerifiableCredentials.Verification.Templates.Item {
    public func get() async throws(Auth0.Failure) -> Auth0.GetVerifiableCredentialTemplateResponseContent { try await self.contract.verifiableCredentials.verification.templates.get(id: self.id) }

    public func update(
        name: String? = nil,
        type: String? = nil,
        dialect: String? = nil,
        presentation: Auth0.MdlPresentationRequest? = nil,
        wellKnownTrustedIssuers: String? = nil,
        version: Double? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateVerifiableCredentialTemplateResponseContent {
        try await self.contract.verifiableCredentials.verification.templates.update(
            id: self.id,
            Auth0Contracts4.VerifiableCredentials.Verification.Templates.Request.Update(
                name: name,
                type: type,
                dialect: dialect,
                presentation: presentation,
                wellKnownTrustedIssuers: wellKnownTrustedIssuers,
                version: version
            )
        )
    }

    public func delete() async throws(Auth0.Failure) { try await self.contract.verifiableCredentials.verification.templates.delete(id: self.id) }
}
