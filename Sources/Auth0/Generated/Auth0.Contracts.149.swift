public import Auth0_Contracts_3
public import Auth0_Types
public import Auth0_Types_1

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
        _ headers: Auth0Contracts3.Jobs.VerificationEmail.Request.CreateHeaders,
        _ request: Auth0Contracts3.Jobs.VerificationEmail.Request.Create
    ) async throws(Auth0.Failure) -> Auth0.CreateVerificationEmailResponseContent {
        try await self.contract.jobs.verificationEmail.create(headers, request)
    }
}
