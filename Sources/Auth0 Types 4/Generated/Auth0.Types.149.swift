public import Auth0_Types_1
public import Auth0_Types_3
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionProfileStrategyOverridesProvisioning: Hashable, Sendable, JSON.Coded {
        public var scim: Auth0.ConnectionProfileProvisioningScim?
        public var googleWorkspace: Auth0.ConnectionProfileProvisioningGoogleWorkspace?

        public init(scim: Auth0.ConnectionProfileProvisioningScim? = nil, googleWorkspace: Auth0.ConnectionProfileProvisioningGoogleWorkspace? = nil) {
            self.scim = scim
            self.googleWorkspace = googleWorkspace
        }
    }
}
