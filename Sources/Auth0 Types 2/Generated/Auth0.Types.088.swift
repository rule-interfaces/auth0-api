public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesConfig: Hashable, Sendable, JSON.Coded {
        public var key: String?
        @Rest
        public var additional: [String: JSON]

        public init(key: String? = nil, additional: [String: JSON] = [:]) {
            self.key = key
            self.additional = additional
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetRulesConfigResponseContent: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var value: String
        @Rest
        public var additional: [String: JSON]

        public init(key: String, value: String, additional: [String: JSON] = [:]) {
            self.key = key
            self.value = value
            self.additional = additional
        }
    }
}
