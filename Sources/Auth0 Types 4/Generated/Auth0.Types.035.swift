public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateEmailProviderResponseContent: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var enabled: Bool?
        public var defaultFromAddress: String?
        public var credentials: Auth0.EmailProviderCredentials?
        public var settings: JSON?

        public init(name: String? = nil, enabled: Bool? = nil, defaultFromAddress: String? = nil, credentials: Auth0.EmailProviderCredentials? = nil, settings: JSON? = nil) {
            self.name = name
            self.enabled = enabled
            self.defaultFromAddress = defaultFromAddress
            self.credentials = credentials
            self.settings = settings
        }
    }
}
