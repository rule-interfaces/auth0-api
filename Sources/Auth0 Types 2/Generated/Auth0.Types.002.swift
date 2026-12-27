public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestActionResponseContent: Hashable, Sendable, JSON.Coded {
        public var payload: JSON?

        public init(payload: JSON? = nil) {
            self.payload = payload
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionBindingWithRef: Hashable, Sendable, JSON.Coded {
        public var ref: Auth0.ActionBindingRef
        public var displayName: String?
        public var secrets: [Auth0.ActionSecretRequest]?

        public init(ref: Auth0.ActionBindingRef, displayName: String? = nil, secrets: [Auth0.ActionSecretRequest]? = nil) {
            self.ref = ref
            self.displayName = displayName
            self.secrets = secrets
        }
    }
}
