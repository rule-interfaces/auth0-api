public import Auth0_Types
public import Auth0_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts4.RiskAssessments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            var newDevice: Auth0Contracts4.RiskAssessments.Settings.NewDevice { get }
            func get() async throws(Auth0.Failure) -> Auth0.GetRiskAssessmentsSettingsResponseContent
            func update(_ request: Auth0Contracts4.RiskAssessments.Settings.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateRiskAssessmentsSettingsResponseContent
        }
    }
}

extension Auth0Contracts4.RiskAssessments.Settings: HTTP.Interface {}

extension Auth0Contracts4.RiskAssessments.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/risk-assessments/settings"
    }
}

extension Auth0Contracts4.RiskAssessments.Settings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/risk-assessments/settings"
        HTTP.Body.json(Auth0Contracts4.RiskAssessments.Settings.Request.Update.self)
    }
}

extension Auth0Contracts4.RiskAssessments.Settings {
    public enum Request {}
}

extension Auth0Contracts4.RiskAssessments.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}
