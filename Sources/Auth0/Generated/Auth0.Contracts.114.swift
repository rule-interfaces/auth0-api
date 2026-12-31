public import Auth0_Contracts_2
public import Auth0_Types_1
public import Coder
public import Email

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
        userId: String,
        email: Coder::Coder.Text<Email::Email.Address>? = nil,
        sendMail: Bool? = nil,
        emailLocale: String? = nil,
        factor: Auth0Contracts2.Guardian.Enrollments.Ticket.Request.Create.Factor? = nil,
        allowMultipleEnrollments: Bool? = nil,
        auth0CustomDomain: String? = nil
    ) async throws(Auth0.Failure) -> Auth0.CreateGuardianEnrollmentTicketResponseContent {
        try await self.contract.guardian.enrollments.ticket.create(
            Auth0Contracts2.Guardian.Enrollments.Ticket.Request.CreateHeaders(auth0CustomDomain: auth0CustomDomain),
            Auth0Contracts2.Guardian.Enrollments.Ticket.Request.Create(
                userId: userId,
                email: email,
                sendMail: sendMail,
                emailLocale: emailLocale,
                factor: factor,
                allowMultipleEnrollments: allowMultipleEnrollments
            )
        )
    }
}
