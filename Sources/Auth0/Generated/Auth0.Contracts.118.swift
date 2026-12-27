import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path.Guardian.Factors.Duo {
    public struct Settings: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Guardian.Factors.Duo {
    public var settings: Auth0.Path.Guardian.Factors.Duo.Settings { .init(contract: contract) }
}

extension Auth0.Path.Guardian.Factors.Duo.Settings {
    public func get() async throws(Auth0.Failure) -> Auth0.GetGuardianFactorDuoSettingsResponseContent { try await self.contract.guardian.factors.duo.settings.get() }

    public func replace(ikey: String? = nil, skey: String? = nil, host: String? = nil) async throws(Auth0.Failure) -> Auth0.SetGuardianFactorDuoSettingsResponseContent {
        try await self.contract.guardian.factors.duo.settings.replace(Auth0Contracts2.Guardian.Factors.Duo.Settings.Request.Replace(ikey: ikey, skey: skey, host: host))
    }

    public func update(ikey: String? = nil, skey: String? = nil, host: String? = nil) async throws(Auth0.Failure) -> Auth0.UpdateGuardianFactorDuoSettingsResponseContent {
        try await self.contract.guardian.factors.duo.settings.update(Auth0Contracts2.Guardian.Factors.Duo.Settings.Request.Update(ikey: ikey, skey: skey, host: host))
    }
}
