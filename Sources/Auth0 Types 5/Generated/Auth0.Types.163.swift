public import Auth0_Types_1
public import Auth0_Types_3
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CspReportingInfrastructure: Hashable, Sendable, JSON.Coded {
        public var reportTo: Auth0.CspReportTo?
        public var reportingEndpoints: [String: String]?

        public init(reportTo: Auth0.CspReportTo? = nil, reportingEndpoints: [String: String]? = nil) {
            self.reportTo = reportTo
            self.reportingEndpoints = reportingEndpoints
        }
    }
}
