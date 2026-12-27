public import Auth0_Types_1
public import Auth0_Types_4
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum FlowActionJson: Hashable, Sendable, JSON.Coded {
        indirect case flowActionJsonCreateJson(Auth0.FlowActionJsonCreateJson)
        indirect case flowActionJsonParseJson(Auth0.FlowActionJsonParseJson)
        indirect case flowActionJsonSerializeJson(Auth0.FlowActionJsonSerializeJson)
        case other(JSON)
    }
}

extension Auth0.FlowActionJson {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("JSON") && json["action"] == .string("CREATE_JSON") {
                    return .flowActionJsonCreateJson(try Auth0.FlowActionJsonCreateJson.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("JSON") && json["action"] == .string("PARSE_JSON") {
                    return .flowActionJsonParseJson(try Auth0.FlowActionJsonParseJson.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("JSON") && json["action"] == .string("SERIALIZE_JSON") {
                    return .flowActionJsonSerializeJson(try Auth0.FlowActionJsonSerializeJson.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flowActionJsonCreateJson(let value): try Auth0.FlowActionJsonCreateJson.coder.json(value)
                case .flowActionJsonParseJson(let value): try Auth0.FlowActionJsonParseJson.coder.json(value)
                case .flowActionJsonSerializeJson(let value): try Auth0.FlowActionJsonSerializeJson.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
