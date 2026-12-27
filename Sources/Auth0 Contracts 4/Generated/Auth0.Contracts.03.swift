public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Auth0Contracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RiskAssessments: RiskAssessments.Interface, Sendable {
        public protocol Interface {
            var settings: Auth0Contracts4.RiskAssessments.Settings { get }
        }
    }
}

extension Auth0Contracts4.RiskAssessments: HTTP.Interface {}
