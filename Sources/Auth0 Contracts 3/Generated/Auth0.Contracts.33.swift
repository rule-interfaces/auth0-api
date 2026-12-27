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
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func list(
                id: String,
                roleId: String,
                _ query: Auth0Contracts3.Organizations.Roles.Members.Request.ListQuery
            ) async throws(Auth0.Failure) -> Auth0.ListOrganizationRoleMembersResponseContent
        }
    }
}

extension Auth0Contracts3.Organizations.Roles.Members: HTTP.Interface {}

extension Auth0Contracts3.Organizations.Roles.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/organizations"
        \.id
        "roles"
        \.roleId
        "members"
        HTTP.Query.form(Auth0Contracts3.Organizations.Roles.Members.Request.ListQuery.self)
    }
}

extension Auth0Contracts3.Organizations.Roles.Members {
    public enum Request {}
}

extension Auth0Contracts3.Organizations.Roles.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var from: String?
        public var take: Int64?
        public var fields: String?
        public var includeFields: Bool?

        public init(from: String? = nil, take: Int64? = nil, fields: String? = nil, includeFields: Bool? = nil) {
            self.from = from
            self.take = take
            self.fields = fields
            self.includeFields = includeFields
        }
    }
}
