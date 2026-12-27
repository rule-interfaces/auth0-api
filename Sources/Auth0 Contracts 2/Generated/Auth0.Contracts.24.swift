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

extension Auth0Contracts2.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func get(id: String, _ query: Auth0Contracts2.Groups.Members.Request.GetQuery) async throws(Auth0.Failure) -> Auth0.GetGroupMembersResponseContent
        }
    }
}

extension Auth0Contracts2.Groups.Members: HTTP.Interface {}

extension Auth0Contracts2.Groups.Members.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/groups"
        \.id
        "members"
        HTTP.Query.form(Auth0Contracts2.Groups.Members.Request.GetQuery.self)
    }
}

extension Auth0Contracts2.Groups.Members {
    public enum Request {}
}

extension Auth0Contracts2.Groups.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?
        public var includeFields: Bool?
        public var from: String?
        public var take: Int64?

        public init(fields: String? = nil, includeFields: Bool? = nil, from: String? = nil, take: Int64? = nil) {
            self.fields = fields
            self.includeFields = includeFields
            self.from = from
            self.take = take
        }
    }
}
