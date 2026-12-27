public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceServerAuthorizationPolicy: Hashable, Sendable, JSON.Coded {
        public var policyId: String

        public init(policyId: String) {
            self.policyId = policyId
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRiskAssessmentsSettingsNewDeviceResponseContent: Hashable, Sendable, JSON.Coded {
        public var rememberFor: Int64

        public init(rememberFor: Int64) {
            self.rememberFor = rememberFor
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateRiskAssessmentsSettingsNewDeviceResponseContent: Hashable, Sendable, JSON.Coded {
        public var rememberFor: Int64

        public init(rememberFor: Int64) {
            self.rememberFor = rememberFor
        }
    }
}
