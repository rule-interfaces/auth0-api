public import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_1

extension Auth0.Path.Guardian.Enrollments {
    public struct Ticket: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Guardian.Enrollments {
    public var ticket: Auth0.Path.Guardian.Enrollments.Ticket { .init(contract: contract) }
}

extension Auth0.Path.Guardian.Enrollments.Ticket {
    public func create(
        _ headers: Auth0Contracts2.Guardian.Enrollments.Ticket.Request.CreateHeaders,
        _ request: Auth0Contracts2.Guardian.Enrollments.Ticket.Request.Create
    ) async throws(Auth0.Failure) -> Auth0.CreateGuardianEnrollmentTicketResponseContent {
        try await self.contract.guardian.enrollments.ticket.create(headers, request)
    }
}
