public import Auth0_Contracts_4
public import Auth0_Types
public import Auth0_Types_1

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
        _ headers: Auth0Contracts4.Tickets.PasswordChange.Request.CreateHeaders,
        _ request: Auth0Contracts4.Tickets.PasswordChange.Request.Create
    ) async throws(Auth0.Failure) -> Auth0.ChangePasswordTicketResponseContent {
        try await self.contract.tickets.passwordChange.create(headers, request)
    }
}
