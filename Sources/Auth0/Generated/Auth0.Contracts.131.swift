import Auth0_Contracts_2
public import Auth0_Types
public import JSON

extension Auth0.Path.Guardian.Factors.PushNotification.Providers {
    public struct Fcm: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Guardian.Factors.PushNotification.Providers {
    public var fcm: Auth0.Path.Guardian.Factors.PushNotification.Providers.Fcm { .init(contract: contract) }
}

extension Auth0.Path.Guardian.Factors.PushNotification.Providers.Fcm {
    public func replace(serverKey: String? = nil) async throws(Auth0.Failure) -> JSON {
        try await self.contract.guardian.factors.pushNotification.providers.fcm.replace(Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Fcm.Request.Replace(serverKey: serverKey))
    }

    public func update(serverKey: String? = nil) async throws(Auth0.Failure) -> JSON {
        try await self.contract.guardian.factors.pushNotification.providers.fcm.update(Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Fcm.Request.Update(serverKey: serverKey))
    }
}
