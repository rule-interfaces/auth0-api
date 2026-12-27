public import Auth0_Types
public import Auth0_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts2.Guardian.Factors.PushNotification.Providers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sns: Sns.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Auth0.Failure) -> Auth0.GetGuardianFactorsProviderSnsResponseContent
            func replace(
                _ request: Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Sns.Request.Replace
            ) async throws(Auth0.Failure) -> Auth0.SetGuardianFactorsProviderPushNotificationSnsResponseContent
            func update(
                _ request: Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Sns.Request.Update
            ) async throws(Auth0.Failure) -> Auth0.UpdateGuardianFactorsProviderPushNotificationSnsResponseContent
        }
    }
}

extension Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Sns: HTTP.Interface {}

extension Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Sns.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/guardian/factors/push-notification/providers/sns"
    }
}

extension Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Sns.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/guardian/factors/push-notification/providers/sns"
        HTTP.Body.json(Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Sns.Request.Replace.self)
    }
}

extension Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Sns.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/guardian/factors/push-notification/providers/sns"
        HTTP.Body.json(Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Sns.Request.Update.self)
    }
}

extension Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Sns {
    public enum Request {}
}

extension Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Sns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var awsAccessKeyId: String?
        public var awsSecretAccessKey: String?
        public var awsRegion: String?
        public var snsApnsPlatformApplicationArn: String?
        public var snsGcmPlatformApplicationArn: String?

        public init(
            awsAccessKeyId: String? = nil,
            awsSecretAccessKey: String? = nil,
            awsRegion: String? = nil,
            snsApnsPlatformApplicationArn: String? = nil,
            snsGcmPlatformApplicationArn: String? = nil
        ) {
            self.awsAccessKeyId = awsAccessKeyId
            self.awsSecretAccessKey = awsSecretAccessKey
            self.awsRegion = awsRegion
            self.snsApnsPlatformApplicationArn = snsApnsPlatformApplicationArn
            self.snsGcmPlatformApplicationArn = snsGcmPlatformApplicationArn
        }
    }
}

extension Auth0Contracts2.Guardian.Factors.PushNotification.Providers.Sns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var awsAccessKeyId: String?
        public var awsSecretAccessKey: String?
        public var awsRegion: String?
        public var snsApnsPlatformApplicationArn: String?
        public var snsGcmPlatformApplicationArn: String?

        public init(
            awsAccessKeyId: String? = nil,
            awsSecretAccessKey: String? = nil,
            awsRegion: String? = nil,
            snsApnsPlatformApplicationArn: String? = nil,
            snsGcmPlatformApplicationArn: String? = nil
        ) {
            self.awsAccessKeyId = awsAccessKeyId
            self.awsSecretAccessKey = awsSecretAccessKey
            self.awsRegion = awsRegion
            self.snsApnsPlatformApplicationArn = snsApnsPlatformApplicationArn
            self.snsGcmPlatformApplicationArn = snsGcmPlatformApplicationArn
        }
    }
}
