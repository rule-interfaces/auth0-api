import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_5
public import Auth0_Types_6

extension Auth0.Path.VerifiableCredentials.Verification {
    public struct Templates: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.VerifiableCredentials.Verification {
    public var templates: Auth0.Path.VerifiableCredentials.Verification.Templates { .init(contract: contract) }
}

extension Auth0.Path.VerifiableCredentials.Verification.Templates {
    public func list(from: String? = nil, take: Int64? = nil) async throws(Auth0.Failure) -> Auth0.ListVerifiableCredentialTemplatesPaginatedResponseContent {
        try await self.contract.verifiableCredentials.verification.templates.list(Auth0Contracts4.VerifiableCredentials.Verification.Templates.Request.ListQuery(from: from, take: take))
    }

    public func create(
        name: String,
        type: String,
        dialect: String,
        presentation: Auth0.MdlPresentationRequest,
        wellKnownTrustedIssuers: String,
        customCertificateAuthority: String? = nil
    ) async throws(Auth0.Failure) -> Auth0.CreateVerifiableCredentialTemplateResponseContent {
        try await self.contract.verifiableCredentials.verification.templates.create(
            Auth0Contracts4.VerifiableCredentials.Verification.Templates.Request.Create(
                name: name,
                type: type,
                dialect: dialect,
                presentation: presentation,
                wellKnownTrustedIssuers: wellKnownTrustedIssuers,
                customCertificateAuthority: customCertificateAuthority
            )
        )
    }
}
