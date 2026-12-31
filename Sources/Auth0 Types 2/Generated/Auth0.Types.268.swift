public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationRequiredParamOption: Hashable, Sendable, JSON.Coded {
        public var value: String?
        public var label: String?

        public init(value: String? = nil, label: String? = nil) {
            self.value = value
            self.label = label
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignupVerification: Hashable, Sendable, JSON.Coded {
        public var active: Bool?

        public init(active: Bool? = nil) {
            self.active = active
        }
    }
}
