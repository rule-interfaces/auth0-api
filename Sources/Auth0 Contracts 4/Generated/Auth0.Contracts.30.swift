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
import JSON

extension Auth0Contracts4.Users.EffectivePermissions.Sources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EffectiveRoles: EffectiveRoles.Interface, Sendable {
        public protocol Interface {
            func list(
                id: String,
                _ query: Auth0Contracts4.Users.EffectivePermissions.Sources.EffectiveRoles.Request.ListQuery
            ) async throws(Auth0.Failure) -> Auth0.ListUserEffectivePermissionRoleSourcesResponseContent
        }
    }
}

extension Auth0Contracts4.Users.EffectivePermissions.Sources.EffectiveRoles: HTTP.Interface {}

extension Auth0Contracts4.Users.EffectivePermissions.Sources.EffectiveRoles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/users"
        \.id
        "effective-permissions/sources/effective-roles"
        HTTP.Query.form(Auth0Contracts4.Users.EffectivePermissions.Sources.EffectiveRoles.Request.ListQuery.self)
    }
}

extension Auth0Contracts4.Users.EffectivePermissions.Sources.EffectiveRoles {
    public enum Request {}
}

extension Auth0Contracts4.Users.EffectivePermissions.Sources.EffectiveRoles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var resourceServerIdentifier: String
        public var permissionName: String
        public var from: String?
        public var take: Int64?

        public init(resourceServerIdentifier: String, permissionName: String, from: String? = nil, take: Int64? = nil) {
            self.resourceServerIdentifier = resourceServerIdentifier
            self.permissionName = permissionName
            self.from = from
            self.take = take
        }
    }
}
