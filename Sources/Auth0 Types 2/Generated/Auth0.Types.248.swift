public import Auth0_Types_1
public import JSON

extension Auth0 {
    public enum FlowActionHttpSendRequestParamsPayload: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([JSON])
        indirect case flowActionHttpSendRequestParamsPayloadObject(JSON)
        case other(JSON)
    }
}

extension Auth0.FlowActionHttpSendRequestParamsPayload {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(JSON.coder).parse(json: json)) }
                if json.isObject { return .flowActionHttpSendRequestParamsPayloadObject(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(JSON.coder).json(value)
                case .flowActionHttpSendRequestParamsPayloadObject(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
