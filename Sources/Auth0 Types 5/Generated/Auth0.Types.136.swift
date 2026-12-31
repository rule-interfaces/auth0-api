public import Auth0_Types_1
public import Auth0_Types_4
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionAuthenticationSignals: Hashable, Sendable, JSON.Coded {
        public var methods: [Auth0.SessionAuthenticationSignal]?
        @Rest
        public var additional: [String: JSON]

        public init(methods: [Auth0.SessionAuthenticationSignal]? = nil, additional: [String: JSON] = [:]) {
            self.methods = methods
            self.additional = additional
        }
    }
}
