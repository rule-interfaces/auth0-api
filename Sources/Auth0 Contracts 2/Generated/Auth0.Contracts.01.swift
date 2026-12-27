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

extension Auth0Contracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConnectionsDirectoryProvisionings: ConnectionsDirectoryProvisionings.Interface, Sendable {
        public protocol Interface {
            func list(_ query: Auth0Contracts2.ConnectionsDirectoryProvisionings.Request.ListQuery) async throws(Auth0.Failure) -> Auth0.ListDirectoryProvisioningsResponseContent
        }
    }
}

extension Auth0Contracts2.ConnectionsDirectoryProvisionings: HTTP.Interface {}

extension Auth0Contracts2.ConnectionsDirectoryProvisionings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/connections-directory-provisionings"
        HTTP.Query.form(Auth0Contracts2.ConnectionsDirectoryProvisionings.Request.ListQuery.self)
    }
}

extension Auth0Contracts2.ConnectionsDirectoryProvisionings {
    public enum Request {}
}

extension Auth0Contracts2.ConnectionsDirectoryProvisionings.Request {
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
