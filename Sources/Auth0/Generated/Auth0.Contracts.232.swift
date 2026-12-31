import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path.Tickets {
    public struct EmailVerification: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Tickets {
    public var emailVerification: Auth0.Path.Tickets.EmailVerification { .init(contract: contract) }
}

extension Auth0.Path.Tickets.EmailVerification {
    public func create(
        userId: String,
        resultUrl: String? = nil,
        clientId: String? = nil,
        organizationId: String? = nil,
        ttlSec: Int64? = nil,
        includeEmailInRedirect: Bool? = nil,
        identity: Auth0.Identity? = nil,
        auth0CustomDomain: String? = nil
    ) async throws(Auth0.Failure) -> Auth0.VerifyEmailTicketResponseContent {
        try await self.contract.tickets.emailVerification.create(
            Auth0Contracts4.Tickets.EmailVerification.Request.CreateHeaders(auth0CustomDomain: auth0CustomDomain),
            Auth0Contracts4.Tickets.EmailVerification.Request.Create(
                userId: userId,
                resultUrl: resultUrl,
                clientId: clientId,
                organizationId: organizationId,
                ttlSec: ttlSec,
                includeEmailInRedirect: includeEmailInRedirect,
                identity: identity
            )
        )
    }
}
