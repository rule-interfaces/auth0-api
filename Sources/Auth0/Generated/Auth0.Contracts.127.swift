import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path.Guardian.Factors.Phone {
    public struct Templates: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Guardian.Factors.Phone {
    public var templates: Auth0.Path.Guardian.Factors.Phone.Templates { .init(contract: contract) }
}

extension Auth0.Path.Guardian.Factors.Phone.Templates {
    public func get() async throws(Auth0.Failure) -> Auth0.GetGuardianFactorPhoneTemplatesResponseContent { try await self.contract.guardian.factors.phone.templates.get() }

    public func replace(enrollmentMessage: String, verificationMessage: String) async throws(Auth0.Failure) -> Auth0.SetGuardianFactorPhoneTemplatesResponseContent {
        try await self.contract.guardian.factors.phone.templates.replace(
            Auth0Contracts2.Guardian.Factors.Phone.Templates.Request.Replace(enrollmentMessage: enrollmentMessage, verificationMessage: verificationMessage)
        )
    }
}
