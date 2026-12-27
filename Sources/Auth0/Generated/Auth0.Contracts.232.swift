public import Auth0_Contracts_4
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
        _ headers: Auth0Contracts4.Tickets.EmailVerification.Request.CreateHeaders,
        _ request: Auth0Contracts4.Tickets.EmailVerification.Request.Create
    ) async throws(Auth0.Failure) -> Auth0.VerifyEmailTicketResponseContent {
        try await self.contract.tickets.emailVerification.create(headers, request)
    }
}
