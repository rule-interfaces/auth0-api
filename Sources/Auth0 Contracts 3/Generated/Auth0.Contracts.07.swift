public import Auth0_Types
public import Auth0_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Auth0Contracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jobs: Jobs.Interface, Sendable {
        public protocol Interface {
            var usersExports: Auth0Contracts3.Jobs.UsersExports { get }
            var usersImports: Auth0Contracts3.Jobs.UsersImports { get }
            var verificationEmail: Auth0Contracts3.Jobs.VerificationEmail { get }
            var errors: Auth0Contracts3.Jobs.Errors { get }
            func get(id: String) async throws(Auth0.Failure) -> Auth0.GetJobResponseContent
        }
    }
}

extension Auth0Contracts3.Jobs: HTTP.Interface {}

extension Auth0Contracts3.Jobs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/jobs"
        \.id
    }
}
