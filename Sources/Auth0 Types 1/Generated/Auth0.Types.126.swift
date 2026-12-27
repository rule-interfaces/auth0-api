public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionPasskeyAuthenticationMethod: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionEmailOtpAuthenticationMethod: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionPhoneOtpAuthenticationMethod: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}
