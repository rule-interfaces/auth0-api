public import Auth0_Types
public import Auth0_Types_1
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
import JSON

extension Auth0Contracts3.Jobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UsersImports: UsersImports.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Auth0Contracts3.Jobs.UsersImports.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateImportUsersResponseContent
        }
    }
}

extension Auth0Contracts3.Jobs.UsersImports: HTTP.Interface {}

extension Auth0Contracts3.Jobs.UsersImports.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/jobs/users-imports"
        HTTP.Body.multipart(Auth0Contracts3.Jobs.UsersImports.Request.Create.self)
    }
}

extension Auth0Contracts3.Jobs.UsersImports {
    public enum Request {}
}

extension Auth0Contracts3.Jobs.UsersImports.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var users: String
        public var connectionId: String
        public var upsert: Bool?
        public var externalId: String?
        public var sendCompletionEmail: Bool?
        public var additional: [String: String]

        public init(users: String, connectionId: String, upsert: Bool? = nil, externalId: String? = nil, sendCompletionEmail: Bool? = nil, additional: [String: String] = [:]) {
            self.users = users
            self.connectionId = connectionId
            self.upsert = upsert
            self.externalId = externalId
            self.sendCompletionEmail = sendCompletionEmail
            self.additional = additional
        }
    }
}

extension Auth0Contracts3.Jobs.UsersImports.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(
            users: values.users,
            connectionId: values.connectionId,
            upsert: values.upsert,
            externalId: values.externalId,
            sendCompletionEmail: values.sendCompletionEmail,
            additional: values.additional
        )
    }

    public var values: Values { .init(users: users, connectionId: connectionId, upsert: upsert, externalId: externalId, sendCompletionEmail: sendCompletionEmail, additional: additional) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension Auth0Contracts3.Jobs.UsersImports.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var users: String
        public var connectionId: String
        public var upsert: Bool?
        public var externalId: String?
        public var sendCompletionEmail: Bool?
        @Remaining
        public var additional: [String: String]

        public init(users: String, connectionId: String, upsert: Bool? = nil, externalId: String? = nil, sendCompletionEmail: Bool? = nil, additional: [String: String] = [:]) {
            self.users = users
            self.connectionId = connectionId
            self.upsert = upsert
            self.externalId = externalId
            self.sendCompletionEmail = sendCompletionEmail
            self.additional = additional
        }
    }
}
