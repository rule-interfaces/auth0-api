public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Auth0Contracts4.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RiskAssessments: RiskAssessments.Interface, Sendable {
        public protocol Interface {
            var clear: Auth0Contracts4.Users.RiskAssessments.Clear { get }
        }
    }
}

extension Auth0Contracts4.Users.RiskAssessments: HTTP.Interface {}
