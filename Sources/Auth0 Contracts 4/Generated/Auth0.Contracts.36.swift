public import Auth0_Types
public import Auth0_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension Auth0Contracts4.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Enrollments: Enrollments.Interface, Sendable {
        public protocol Interface {
            func list(id: String) async throws(Auth0.Failure) -> [Auth0.UsersEnrollment]
        }
    }
}

extension Auth0Contracts4.Users.Enrollments: HTTP.Interface {}

extension Auth0Contracts4.Users.Enrollments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/users"
        \.id
        "enrollments"
    }
}
