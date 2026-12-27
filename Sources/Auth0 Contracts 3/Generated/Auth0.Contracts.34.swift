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

extension Auth0Contracts3.Organizations.Roles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            func list(
                organizationId: String,
                roleId: String,
                _ query: Auth0Contracts3.Organizations.Roles.Groups.Request.ListQuery
            ) async throws(Auth0.Failure) -> Auth0.ListOrganizationRoleGroupsResponseContent
        }
    }
}

extension Auth0Contracts3.Organizations.Roles.Groups: HTTP.Interface {}

extension Auth0Contracts3.Organizations.Roles.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/organizations"
        \.organizationId
        "roles"
        \.roleId
        "groups"
        HTTP.Query.form(Auth0Contracts3.Organizations.Roles.Groups.Request.ListQuery.self)
    }
}

extension Auth0Contracts3.Organizations.Roles.Groups {
    public enum Request {}
}

extension Auth0Contracts3.Organizations.Roles.Groups.Request {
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
