public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkAclHttpMessageSignature: Hashable, Sendable, JSON.Coded {
        public var keys: [Auth0.NetworkAclHttpMessageSignatureKey]

        public init(keys: [Auth0.NetworkAclHttpMessageSignatureKey]) {
            self.keys = keys
        }
    }
}
