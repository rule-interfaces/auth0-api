public import Auth0_Types
public import Auth0_Types_4
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Auth0Contracts3.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            var roles: Auth0Contracts3.Organizations.Groups.Roles { get }
            func list(organizationId: String, _ query: Auth0Contracts3.Organizations.Groups.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListOrganizationGroupsResponseContent
        }
    }
}

extension Auth0Contracts3.Organizations.Groups: HTTP.Interface {}

extension Auth0Contracts3.Organizations.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/organizations/name/{}")
        "api/v2/organizations"
        \.organizationId
        "groups"
        HTTP.Query.form(Auth0Contracts3.Organizations.Groups.Request.ListQuery.self)
    }
}

extension Auth0Contracts3.Organizations.Groups {
    public enum Request {}
}

extension Auth0Contracts3.Organizations.Groups.Request {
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
