public import Auth0_Types
public import Auth0_Types_5
public import Auth0_Types_6
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UserAttributeProfiles: UserAttributeProfiles.Interface, Sendable {
        public protocol Interface {
            var templates: Auth0Contracts4.UserAttributeProfiles.Templates { get }
            func list(_ query: Auth0Contracts4.UserAttributeProfiles.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListUserAttributeProfilesPaginatedResponseContent
            func create(_ request: Auth0Contracts4.UserAttributeProfiles.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateUserAttributeProfileResponseContent
            func get(id: String) async throws(Auth0.Failure) -> Auth0.GetUserAttributeProfileResponseContent
            func update(id: String, _ request: Auth0Contracts4.UserAttributeProfiles.Request.Update) async throws(Auth0.Failure) -> Auth0.UpdateUserAttributeProfileResponseContent
            func delete(id: String) async throws(Auth0.Failure)
        }
    }
}

extension Auth0Contracts4.UserAttributeProfiles: HTTP.Interface {}

extension Auth0Contracts4.UserAttributeProfiles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/user-attribute-profiles"
        HTTP.Query.form(Auth0Contracts4.UserAttributeProfiles.Request.ListQuery.self)
    }
}

extension Auth0Contracts4.UserAttributeProfiles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/user-attribute-profiles"
        HTTP.Body.json(Auth0Contracts4.UserAttributeProfiles.Request.Create.self)
    }
}

extension Auth0Contracts4.UserAttributeProfiles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/user-attribute-profiles/templates")
        "api/v2/user-attribute-profiles"
        \.id
    }
}

extension Auth0Contracts4.UserAttributeProfiles.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/user-attribute-profiles"
        \.id
        HTTP.Body.json(Auth0Contracts4.UserAttributeProfiles.Request.Update.self)
    }
}

extension Auth0Contracts4.UserAttributeProfiles.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/user-attribute-profiles"
        \.id
    }
}

extension Auth0Contracts4.UserAttributeProfiles {
    public enum Request {}
}

extension Auth0Contracts4.UserAttributeProfiles.Request {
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

extension Auth0Contracts4.UserAttributeProfiles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var userAttributes: [String: Auth0.UserAttributeProfileUserAttributeAdditionalProperties]
        public var userId: Auth0.UserAttributeProfileUserId?

        public init(name: String, userAttributes: [String: Auth0.UserAttributeProfileUserAttributeAdditionalProperties], userId: Auth0.UserAttributeProfileUserId? = nil) {
            self.name = name
            self.userAttributes = userAttributes
            self.userId = userId
        }
    }
}

extension Auth0Contracts4.UserAttributeProfiles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var userId: Auth0.UserAttributeProfileUserId?
        public var userAttributes: [String: Auth0.UserAttributeProfileUserAttributeAdditionalProperties]?

        public init(name: String? = nil, userId: Auth0.UserAttributeProfileUserId? = nil, userAttributes: [String: Auth0.UserAttributeProfileUserAttributeAdditionalProperties]? = nil) {
            self.name = name
            self.userId = userId
            self.userAttributes = userAttributes
        }
    }
}
