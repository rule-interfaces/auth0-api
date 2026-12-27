public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateGuardianFactorsProviderPushNotificationSnsResponseContent: Hashable, Sendable, JSON.Coded {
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
