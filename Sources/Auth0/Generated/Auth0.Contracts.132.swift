import Auth0_Contracts_2
public import Auth0_Types
public import JSON

extension Auth0.Path.Guardian.Factors.PushNotification.Providers {
    public struct Fcmv1: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Guardian.Factors.PushNotification.Providers {
    public var fcmv1: Auth0.Path.Guardian.Factors.PushNotification.Providers.Fcmv1 { .init(contract: contract) }
}

extension Auth0.Path.Guardian.Factors.PushNotification.Providers.Fcmv1 {
    public func replace(serverCredentials: String? = nil) async throws(Auth0.Failure) -> JSON {
        try await self.contract.guardian.factors.pushNotification.providers.fcmv1.replace(
            Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Fcmv1.Request.Replace(serverCredentials: serverCredentials)
        )
    }

    public func update(serverCredentials: String? = nil) async throws(Auth0.Failure) -> JSON {
        try await self.contract.guardian.factors.pushNotification.providers.fcmv1.update(
            Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Fcmv1.Request.Update(serverCredentials: serverCredentials)
        )
    }
}
