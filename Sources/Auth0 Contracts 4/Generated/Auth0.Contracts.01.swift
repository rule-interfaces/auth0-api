public import Auth0_Types
public import Auth0_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts4.RiskAssessments.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NewDevice: NewDevice.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Auth0.Failure) -> Auth0.GetRiskAssessmentsSettingsNewDeviceResponseContent
            func update(_ request: Auth0Contracts4.RiskAssessments.Settings.NewDevice.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateRiskAssessmentsSettingsNewDeviceResponseContent
        }
    }
}

extension Auth0Contracts4.RiskAssessments.Settings.NewDevice: HTTP.Interface {}

extension Auth0Contracts4.RiskAssessments.Settings.NewDevice.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/risk-assessments/settings/new-device"
    }
}

extension Auth0Contracts4.RiskAssessments.Settings.NewDevice.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/risk-assessments/settings/new-device"
        HTTP.Body.json(Auth0Contracts4.RiskAssessments.Settings.NewDevice.Request.Update.self)
    }
}

extension Auth0Contracts4.RiskAssessments.Settings.NewDevice {
    public enum Request {}
}

extension Auth0Contracts4.RiskAssessments.Settings.NewDevice.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var rememberFor: Int64

        public init(rememberFor: Int64) {
            self.rememberFor = rememberFor
        }
    }
}
