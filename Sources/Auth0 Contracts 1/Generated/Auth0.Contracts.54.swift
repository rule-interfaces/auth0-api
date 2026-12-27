public import Auth0_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension Auth0Contracts1.Connections {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func delete(id: String, _ query: Auth0Contracts1.Connections.Users.Request.DeleteQuery) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts1.Connections.Users: HTTP.Interface {}

extension Auth0Contracts1.Connections.Users.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/connections"
        \.id
        "users"
        HTTP.Query.form(Auth0Contracts1.Connections.Users.Request.DeleteQuery.self)
    }
}

extension Auth0Contracts1.Connections.Users {
    public enum Request {}
}

extension Auth0Contracts1.Connections.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var email: String

        public init(email: String) {
            self.email = email
        }
    }
}
