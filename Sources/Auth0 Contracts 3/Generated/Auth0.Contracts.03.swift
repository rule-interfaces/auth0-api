public import Auth0_Types
public import Auth0_Types_1
public import Auth0_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Auth0Contracts3.Jobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UsersExports: UsersExports.Interface, Sendable {
        public protocol Interface {
            func create(_ request: Auth0Contracts3.Jobs.UsersExports.Request.Create) async throws(Auth0.Failure) -> Auth0.CreateExportUsersResponseContent
        }
    }
}

extension Auth0Contracts3.Jobs.UsersExports: HTTP.Interface {}

extension Auth0Contracts3.Jobs.UsersExports.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/jobs/users-exports"
        HTTP.Body.json(Auth0Contracts3.Jobs.UsersExports.Request.Create.self)
    }
}

extension Auth0Contracts3.Jobs.UsersExports {
    public enum Request {}
}

extension Auth0Contracts3.Jobs.UsersExports.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var connectionId: String?
        public var format: Auth0Contracts3.Jobs.UsersExports.Request.Create.Format?
        public var limit: Int64?
        public var fields: [Auth0.CreateExportUsersFields]?

        public init(connectionId: String? = nil, format: Auth0Contracts3.Jobs.UsersExports.Request.Create.Format? = nil, limit: Int64? = nil, fields: [Auth0.CreateExportUsersFields]? = nil) {
            self.connectionId = connectionId
            self.format = format
            self.limit = limit
            self.fields = fields
        }
    }
}

extension Auth0Contracts3.Jobs.UsersExports.Request.Create.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "csv": .csv
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .csv: "csv"
        case .other(let value): value
        }
    }
}

extension Auth0Contracts3.Jobs.UsersExports.Request.Create {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case csv
        case other(String)
    }
}
