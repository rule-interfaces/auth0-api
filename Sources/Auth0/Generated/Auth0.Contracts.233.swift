import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_1
public import Coder
public import Email

extension Auth0.Path.Tickets {
    public struct PasswordChange: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Tickets {
    public var passwordChange: Auth0.Path.Tickets.PasswordChange { .init(contract: contract) }
}

extension Auth0.Path.Tickets.PasswordChange {
    public func create(
        resultUrl: String? = nil,
        userId: String? = nil,
        clientId: String? = nil,
        organizationId: String? = nil,
        connectionId: String? = nil,
        email: Coder::Coder.Text<Email::Email.Address>? = nil,
        ttlSec: Int64? = nil,
        markEmailAsVerified: Bool? = nil,
        includeEmailInRedirect: Bool? = nil,
        identity: Auth0.ChangePasswordTicketIdentity? = nil,
        auth0CustomDomain: String? = nil
    ) async throws(Auth0.Failure) -> Auth0.ChangePasswordTicketResponseContent {
        try await self.contract.tickets.passwordChange.create(
            Auth0Contracts4.Tickets.PasswordChange.Request.CreateHeaders(auth0CustomDomain: auth0CustomDomain),
            Auth0Contracts4.Tickets.PasswordChange.Request.Create(
                resultUrl: resultUrl,
                userId: userId,
                clientId: clientId,
                organizationId: organizationId,
                connectionId: connectionId,
                email: email,
                ttlSec: ttlSec,
                markEmailAsVerified: markEmailAsVerified,
                includeEmailInRedirect: includeEmailInRedirect,
                identity: identity
            )
        )
    }
}
