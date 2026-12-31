public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionProfileProvisioningScim: Hashable, Sendable, JSON.Coded {
        public var tokens: Auth0.ConnectionProfileProvisioningScimTokens

        public init(tokens: Auth0.ConnectionProfileProvisioningScimTokens) {
            self.tokens = tokens
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionValidationOptions: Hashable, Sendable, JSON.Coded {
        public var username: Auth0.ConnectionUsernameValidationOptions?

        public init(username: Auth0.ConnectionUsernameValidationOptions? = nil) {
            self.username = username
        }
    }
}
