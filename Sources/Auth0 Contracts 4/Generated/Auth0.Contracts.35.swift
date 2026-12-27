public import Auth0_Types
public import Auth0_Types_4
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Auth0Contracts4.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EffectiveRoles: EffectiveRoles.Interface, Sendable {
        public protocol Interface {
            var sources: Auth0Contracts4.Users.EffectiveRoles.Sources { get }
            func list(id: String, _ query: Auth0Contracts4.Users.EffectiveRoles.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListUserEffectiveRolesResponseContent
        }
    }
}

extension Auth0Contracts4.Users.EffectiveRoles: HTTP.Interface {}

extension Auth0Contracts4.Users.EffectiveRoles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/users"
        \.id
        "effective-roles"
        HTTP.Query.form(Auth0Contracts4.Users.EffectiveRoles.Request.ListQuery.self)
    }
}

extension Auth0Contracts4.Users.EffectiveRoles {
    public enum Request {}
}

extension Auth0Contracts4.Users.EffectiveRoles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var from: String?
        public var take: Int64?

        public init(from: String? = nil, take: Int64? = nil) {
            self.from = from
            self.take = take
        }
    }
}
