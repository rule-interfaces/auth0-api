public import Auth0_Types
public import Auth0_Types_1
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension Auth0Contracts4.Stats {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Daily: Daily.Interface, Sendable {
        public protocol Interface {
            func list(_ query: Auth0Contracts4.Stats.Daily.Request.ListQuery) async throws(Auth0.Failure) -> [Auth0.DailyStats]
        }
    }
}

extension Auth0Contracts4.Stats.Daily: HTTP.Interface {}

extension Auth0Contracts4.Stats.Daily.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/stats/daily"
        HTTP.Query.form(Auth0Contracts4.Stats.Daily.Request.ListQuery.self)
    }
}

extension Auth0Contracts4.Stats.Daily {
    public enum Request {}
}

extension Auth0Contracts4.Stats.Daily.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var from: String?
        public var to: String?

        public init(from: String? = nil, to: String? = nil) {
            self.from = from
            self.to = to
        }
    }
}
