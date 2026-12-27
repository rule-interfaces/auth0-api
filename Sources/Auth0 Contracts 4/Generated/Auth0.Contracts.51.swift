public import Auth0_Types
public import Auth0_Types_5
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension Auth0Contracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UsersByEmail: UsersByEmail.Interface, Sendable {
        public protocol Interface {
            func list(_ query: Auth0Contracts4.UsersByEmail.Request.ListQuery) async throws(Auth0.Failure) -> [Auth0.UserResponseSchema]
        }
    }
}

extension Auth0Contracts4.UsersByEmail: HTTP.Interface {}

extension Auth0Contracts4.UsersByEmail.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/users-by-email"
        HTTP.Query.form(Auth0Contracts4.UsersByEmail.Request.ListQuery.self)
    }
}

extension Auth0Contracts4.UsersByEmail {
    public enum Request {}
}

extension Auth0Contracts4.UsersByEmail.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var email: String
        public var fields: String?
        public var includeFields: Bool?

        public init(email: String, fields: String? = nil, includeFields: Bool? = nil) {
            self.email = email
            self.fields = fields
            self.includeFields = includeFields
        }
    }
}
