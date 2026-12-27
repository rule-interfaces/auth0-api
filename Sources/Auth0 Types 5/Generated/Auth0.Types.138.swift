public import Auth0_Types_1
public import Auth0_Types_3
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentSecurityPolicyConfig: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var policies: [Auth0.CspPolicy]?
        public var reportingInfrastructure: Auth0.CspReportingInfrastructure?

        public init(enabled: Bool? = nil, policies: [Auth0.CspPolicy]? = nil, reportingInfrastructure: Auth0.CspReportingInfrastructure? = nil) {
            self.enabled = enabled
            self.policies = policies
            self.reportingInfrastructure = reportingInfrastructure
        }
    }
}
