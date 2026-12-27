public import Auth0_Types
public import Auth0_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Auth0Contracts2.Guardian {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Enrollments: Enrollments.Interface, Sendable {
        public protocol Interface {
            var ticket: Auth0Contracts2.Guardian.Enrollments.Ticket { get }
            func get(id: String) async throws(Auth0.Failure) -> Auth0.GetGuardianEnrollmentResponseContent
            func delete(id: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts2.Guardian.Enrollments: HTTP.Interface {}

extension Auth0Contracts2.Guardian.Enrollments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/guardian/enrollments"
        \.id
    }
}

extension Auth0Contracts2.Guardian.Enrollments.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/guardian/enrollments"
        \.id
    }
}
