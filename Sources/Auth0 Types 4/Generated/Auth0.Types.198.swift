public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionAuth0SendRequestParams: Hashable, Sendable, JSON.Coded {
        public var connectionId: String
        public var pathname: String
        public var method: Auth0.FlowActionAuth0SendRequestParams.Method?
        public var headers: JSON?
        public var params: [String: Auth0.FlowActionAuth0SendRequestParams.Params?]?
        public var payload: Auth0.FlowActionAuth0SendRequestParamsPayload?

        public init(
            connectionId: String,
            pathname: String,
            method: Auth0.FlowActionAuth0SendRequestParams.Method? = nil,
            headers: JSON? = nil,
            params: [String: Auth0.FlowActionAuth0SendRequestParams.Params?]? = nil,
            payload: Auth0.FlowActionAuth0SendRequestParamsPayload? = nil
        ) {
            self.connectionId = connectionId
            self.pathname = pathname
            self.method = method
            self.headers = headers
            self.params = params
            self.payload = payload
        }
    }
}

extension Auth0.FlowActionAuth0SendRequestParams.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "POST": .post
            case "PUT": .put
            case "PATCH": .patch
            case "DELETE": .delete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .post: "POST"
        case .put: "PUT"
        case .patch: "PATCH"
        case .delete: "DELETE"
        case .other(let value): value
        }
    }
}

extension Auth0.FlowActionAuth0SendRequestParams.Params {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Auth0.FlowActionAuth0SendRequestParams {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case put
        case patch
        case delete
        case other(String)
    }
}

extension Auth0.FlowActionAuth0SendRequestParams {
    public enum Params: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}
