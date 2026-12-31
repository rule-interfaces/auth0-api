import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_2

extension Auth0.Path.Jobs {
    public struct VerificationEmail: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Jobs {
    public var verificationEmail: Auth0.Path.Jobs.VerificationEmail { .init(contract: contract) }
}

extension Auth0.Path.Jobs.VerificationEmail {
    public func create(
        userId: String,
        clientId: String? = nil,
        identity: Auth0.Identity? = nil,
        organizationId: String? = nil,
        auth0CustomDomain: String? = nil
    ) async throws(Auth0.Failure) -> Auth0.CreateVerificationEmailResponseContent {
        try await self.contract.jobs.verificationEmail.create(
            Auth0Contracts3.Jobs.VerificationEmail.Request.CreateHeaders(auth0CustomDomain: auth0CustomDomain),
            Auth0Contracts3.Jobs.VerificationEmail.Request.Create(userId: userId, clientId: clientId, identity: identity, organizationId: organizationId)
        )
    }
}
