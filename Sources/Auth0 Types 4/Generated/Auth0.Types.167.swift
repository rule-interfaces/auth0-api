public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionHttpSendRequestParams: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var connectionId: String?
        public var method: Auth0.FlowActionHttpSendRequestParams.Method?
        public var headers: JSON?
        public var basic: Auth0.FlowActionHttpSendRequestParamsBasicAuth?
        public var params: [String: Auth0.FlowActionHttpSendRequestParams.Params?]?
        public var payload: Auth0.FlowActionHttpSendRequestParamsPayload?
        public var contentType: Auth0.FlowActionHttpSendRequestParams.ContentType?

        public init(
            url: String,
            connectionId: String? = nil,
            method: Auth0.FlowActionHttpSendRequestParams.Method? = nil,
            headers: JSON? = nil,
            basic: Auth0.FlowActionHttpSendRequestParamsBasicAuth? = nil,
            params: [String: Auth0.FlowActionHttpSendRequestParams.Params?]? = nil,
            payload: Auth0.FlowActionHttpSendRequestParamsPayload? = nil,
            contentType: Auth0.FlowActionHttpSendRequestParams.ContentType? = nil
        ) {
            self.url = url
            self.connectionId = connectionId
            self.method = method
            self.headers = headers
            self.basic = basic
            self.params = params
            self.payload = payload
            self.contentType = contentType
        }
    }
}

extension Auth0.FlowActionHttpSendRequestParams.Method {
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

extension Auth0.FlowActionHttpSendRequestParams.Params {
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

extension Auth0.FlowActionHttpSendRequestParams.ContentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "JSON": .json
            case "FORM": .form
            case "XML": .xml
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "JSON"
        case .form: "FORM"
        case .xml: "XML"
        case .other(let value): value
        }
    }
}

extension Auth0.FlowActionHttpSendRequestParams {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case put
        case patch
        case delete
        case other(String)
    }
}

extension Auth0.FlowActionHttpSendRequestParams {
    public enum Params: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Auth0.FlowActionHttpSendRequestParams {
    public enum ContentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case form
        case xml
        case other(String)
    }
}
