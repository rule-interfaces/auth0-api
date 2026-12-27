public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateGuardianFactorsProviderPushNotificationApnsResponseContent: Hashable, Sendable, JSON.Coded {
        public var sandbox: Bool?
        public var bundleId: String?

        public init(sandbox: Bool? = nil, bundleId: String? = nil) {
            self.sandbox = sandbox
            self.bundleId = bundleId
        }
    }
}
