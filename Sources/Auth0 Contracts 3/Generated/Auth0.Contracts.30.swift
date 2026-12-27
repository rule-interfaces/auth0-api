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

extension Auth0Contracts3.Organizations.Members {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EffectiveRoles: EffectiveRoles.Interface, Sendable {
        public protocol Interface {
            var sources: Auth0Contracts3.Organizations.Members.EffectiveRoles.Sources { get }
            func list(
                id: String,
                userId: String,
                _ query: Auth0Contracts3.Organizations.Members.EffectiveRoles.Request.ListQuery
            ) async throws(Auth0.Failure) -> Auth0.ListOrganizationMemberEffectiveRolesResponseContent
        }
    }
}

extension Auth0Contracts3.Organizations.Members.EffectiveRoles: HTTP.Interface {}

extension Auth0Contracts3.Organizations.Members.EffectiveRoles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/organizations"
        \.id
        "members"
        \.userId
        "effective-roles"
        HTTP.Query.form(Auth0Contracts3.Organizations.Members.EffectiveRoles.Request.ListQuery.self)
    }
}

extension Auth0Contracts3.Organizations.Members.EffectiveRoles {
    public enum Request {}
}

extension Auth0Contracts3.Organizations.Members.EffectiveRoles.Request {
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
