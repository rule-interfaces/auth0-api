import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path.Guardian.Factors.PushNotification.Providers {
    public struct Apns: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Guardian.Factors.PushNotification.Providers {
    public var apns: Auth0.Path.Guardian.Factors.PushNotification.Providers.Apns { .init(contract: contract) }
}

extension Auth0.Path.Guardian.Factors.PushNotification.Providers.Apns {
    public func get() async throws(Auth0.Failure) -> Auth0.GetGuardianFactorsProviderApnsResponseContent { try await self.contract.guardian.factors.pushNotification.providers.apns.get() }

    public func replace(sandbox: Bool? = nil, bundleId: String? = nil, p12: String? = nil) async throws(Auth0.Failure) -> Auth0.SetGuardianFactorsProviderPushNotificationApnsResponseContent {
        try await self.contract.guardian.factors.pushNotification.providers.apns.replace(
            Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Apns.Request.Replace(sandbox: sandbox, bundleId: bundleId, p12: p12)
        )
    }

    public func update(sandbox: Bool? = nil, bundleId: String? = nil, p12: String? = nil) async throws(Auth0.Failure) -> Auth0.UpdateGuardianFactorsProviderPushNotificationApnsResponseContent {
        try await self.contract.guardian.factors.pushNotification.providers.apns.update(
            Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Apns.Request.Update(sandbox: sandbox, bundleId: bundleId, p12: p12)
        )
    }
}
