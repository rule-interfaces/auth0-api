public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NativeSocialLoginGooglePatch: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FedCMLoginGooglePatch: Hashable, Sendable, JSON.Coded {
        public var isEnabled: Bool?

        public init(isEnabled: Bool? = nil) {
            self.isEnabled = isEnabled
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDefaultCanonicalDomainResponseContent: Hashable, Sendable, JSON.Coded {
        public var domain: String

        public init(domain: String) {
            self.domain = domain
        }
    }
}
