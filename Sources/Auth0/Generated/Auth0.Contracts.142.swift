import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path.Guardian {
    public struct Settings: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Guardian {
    public var settings: Auth0.Path.Guardian.Settings { .init(contract: contract) }
}

extension Auth0.Path.Guardian.Settings {
    public func get() async throws(Auth0.Failure) -> Auth0.GetGuardianSettingsResponseContent { try await self.contract.guardian.settings.get() }

    public func replace(
        displayRememberMeCheckbox: Bool,
        rememberMeDefaultValue: Bool,
        mfaSessionInactivityTimeout: Int64,
        mfaSessionOverallTimeout: Int64
    ) async throws(Auth0.Failure) -> Auth0.SetGuardianSettingsResponseContent {
        try await self.contract.guardian.settings.replace(
            Auth0Contracts2.Guardian.Settings.Request.Replace(
                displayRememberMeCheckbox: displayRememberMeCheckbox,
                rememberMeDefaultValue: rememberMeDefaultValue,
                mfaSessionInactivityTimeout: mfaSessionInactivityTimeout,
                mfaSessionOverallTimeout: mfaSessionOverallTimeout
            )
        )
    }
}
