import Auth0_Contracts_2
public import Auth0_Types
public import Auth0_Types_2

extension Auth0.Path.Guardian.Factors.PushNotification.Providers {
    public struct Sns: Sendable {
        package let contract: Auth0Contracts.API
    }
}

extension Auth0.Path.Guardian.Factors.PushNotification.Providers {
    public var sns: Auth0.Path.Guardian.Factors.PushNotification.Providers.Sns { .init(contract: contract) }
}

extension Auth0.Path.Guardian.Factors.PushNotification.Providers.Sns {
    public func get() async throws(Auth0.Failure) -> Auth0.GetGuardianFactorsProviderSnsResponseContent { try await self.contract.guardian.factors.pushNotification.providers.sns.get() }

    public func replace(
        awsAccessKeyId: String? = nil,
        awsSecretAccessKey: String? = nil,
        awsRegion: String? = nil,
        snsApnsPlatformApplicationArn: String? = nil,
        snsGcmPlatformApplicationArn: String? = nil
    ) async throws(Auth0.Failure) -> Auth0.SetGuardianFactorsProviderPushNotificationSnsResponseContent {
        try await self.contract.guardian.factors.pushNotification.providers.sns.replace(
            Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Sns.Request.Replace(
                awsAccessKeyId: awsAccessKeyId,
                awsSecretAccessKey: awsSecretAccessKey,
                awsRegion: awsRegion,
                snsApnsPlatformApplicationArn: snsApnsPlatformApplicationArn,
                snsGcmPlatformApplicationArn: snsGcmPlatformApplicationArn
            )
        )
    }

    public func update(
        awsAccessKeyId: String? = nil,
        awsSecretAccessKey: String? = nil,
        awsRegion: String? = nil,
        snsApnsPlatformApplicationArn: String? = nil,
        snsGcmPlatformApplicationArn: String? = nil
    ) async throws(Auth0.Failure) -> Auth0.UpdateGuardianFactorsProviderPushNotificationSnsResponseContent {
        try await self.contract.guardian.factors.pushNotification.providers.sns.update(
            Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Sns.Request.Update(
                awsAccessKeyId: awsAccessKeyId,
                awsSecretAccessKey: awsSecretAccessKey,
                awsRegion: awsRegion,
                snsApnsPlatformApplicationArn: snsApnsPlatformApplicationArn,
                snsGcmPlatformApplicationArn: snsGcmPlatformApplicationArn
            )
        )
    }
}
