import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path.Guardian.Factors.Phone {
    public struct Settings: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Guardian.Factors.Phone {
    public var settings: Auth0.Path.Guardian.Factors.Phone.Settings { .init(contract: contract) }
}

extension Auth0.Path.Guardian.Factors.Phone.Settings {
    public func get() async throws(Auth0.Failure) -> Auth0.GetPhoneFactorSettingsResponseContent { try await self.contract.guardian.factors.phone.settings.get() }

    public func replace(otpLength: Int64, otpExpirationTime: Int64) async throws(Auth0.Failure) -> Auth0.SetPhoneFactorSettingsResponseContent {
        try await self.contract.guardian.factors.phone.settings.replace(Auth0Contracts2.Guardian.Factors.Phone.Settings.Request.Replace(otpLength: otpLength, otpExpirationTime: otpExpirationTime))
    }
}
