public import Auth0_Types_1
public import Auth0_Types_4
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum FlowActionXml: Hashable, Sendable, JSON.Coded {
        indirect case flowActionXmlParseXml(Auth0.FlowActionXmlParseXml)
        indirect case flowActionXmlSerializeXml(Auth0.FlowActionXmlSerializeXml)
        case other(JSON)
    }
}

extension Auth0.FlowActionXml {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("XML") && json["action"] == .string("PARSE_XML") { return .flowActionXmlParseXml(try Auth0.FlowActionXmlParseXml.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("XML") && json["action"] == .string("SERIALIZE_XML") {
                    return .flowActionXmlSerializeXml(try Auth0.FlowActionXmlSerializeXml.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flowActionXmlParseXml(let value): try Auth0.FlowActionXmlParseXml.coder.json(value)
                case .flowActionXmlSerializeXml(let value): try Auth0.FlowActionXmlSerializeXml.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
