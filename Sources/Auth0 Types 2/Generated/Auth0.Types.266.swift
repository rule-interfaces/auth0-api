public import Auth0_Types_1
public import JSON

extension Auth0 {
    public enum FlowActionWhatsappSendMessageParamsPayload: Hashable, Sendable, JSON.Coded {
        indirect case flowActionWhatsappSendMessageParamsPayloadObject(JSON)
        indirect case text(String)
        case other(JSON)
    }
}

extension Auth0.FlowActionWhatsappSendMessageParamsPayload {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .flowActionWhatsappSendMessageParamsPayloadObject(try JSON.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flowActionWhatsappSendMessageParamsPayloadObject(let value): try JSON.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
