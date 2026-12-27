import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path.Guardian.Factors.Email {
    public struct Settings: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Guardian.Factors.Email {
    public var settings: Auth0.Path.Guardian.Factors.Email.Settings { .init(contract: contract) }
}

extension Auth0.Path.Guardian.Factors.Email.Settings {
    public func get() async throws(Auth0.Failure) -> Auth0.GetEmailFactorSettingsResponseContent { try await self.contract.guardian.factors.email.settings.get() }

    public func replace(otpLength: Int64, otpExpirationTime: Int64) async throws(Auth0.Failure) -> Auth0.SetEmailFactorSettingsResponseContent {
        try await self.contract.guardian.factors.email.settings.replace(Auth0Contracts2.Guardian.Factors.Email.Settings.Request.Replace(otpLength: otpLength, otpExpirationTime: otpExpirationTime))
    }
}
