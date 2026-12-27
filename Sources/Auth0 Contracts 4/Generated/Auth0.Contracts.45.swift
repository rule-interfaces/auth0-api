public import Auth0_Types
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts4.Users.RiskAssessments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clear: Clear.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(id: String, _ request: Auth0Contracts4.Users.RiskAssessments.Clear.RequestValues.CallAsFunction) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts4.Users.RiskAssessments.Clear: HTTP.Interface {}

extension Auth0Contracts4.Users.RiskAssessments.Clear.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/users"
        \.id
        "risk-assessments/clear"
        HTTP.Body.json(Auth0Contracts4.Users.RiskAssessments.Clear.RequestValues.CallAsFunction.self)
    }
}

extension Auth0Contracts4.Users.RiskAssessments.Clear {
    public enum RequestValues {}
}

extension Auth0Contracts4.Users.RiskAssessments.Clear.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var connection: String
        public var assessors: [String]

        public init(connection: String, assessors: [String]) {
            self.connection = connection
            self.assessors = assessors
        }
    }
}
