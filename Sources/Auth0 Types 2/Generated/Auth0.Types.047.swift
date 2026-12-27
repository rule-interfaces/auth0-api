public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetGuardianFactorsProviderApnsResponseContent: Hashable, Sendable, JSON.Coded {
        public var bundleId: String?
        public var sandbox: Bool?
        public var enabled: Bool?

        public init(bundleId: String? = nil, sandbox: Bool? = nil, enabled: Bool? = nil) {
            self.bundleId = bundleId
            self.sandbox = sandbox
            self.enabled = enabled
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetGuardianFactorsProviderPushNotificationApnsResponseContent: Hashable, Sendable, JSON.Coded {
        public var sandbox: Bool?
        public var bundleId: String?

        public init(sandbox: Bool? = nil, bundleId: String? = nil) {
            self.sandbox = sandbox
            self.bundleId = bundleId
        }
    }
}
