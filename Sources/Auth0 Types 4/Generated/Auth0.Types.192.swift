public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionAuthenticationSignal: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var timestamp: Auth0.SessionDate?
        public var type: String?
        @Rest
        public var additional: [String: JSON]

        public init(name: String? = nil, timestamp: Auth0.SessionDate? = nil, type: String? = nil, additional: [String: JSON] = [:]) {
            self.name = name
            self.timestamp = timestamp
            self.type = type
            self.additional = additional
        }
    }
}
