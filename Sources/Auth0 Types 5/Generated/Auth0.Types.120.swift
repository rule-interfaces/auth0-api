public import Auth0_Types_1
public import Auth0_Types_4
public import JSON

extension Auth0 {
    public enum FlowActionTwilio: Hashable, Sendable, JSON.Coded {
        indirect case flowActionTwilioMakeCall(Auth0.FlowActionTwilioMakeCall)
        indirect case flowActionTwilioSendSms(Auth0.FlowActionTwilioSendSms)
        case other(JSON)
    }
}

extension Auth0.FlowActionTwilio {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("TWILIO") && json["action"] == .string("MAKE_CALL") {
                    return .flowActionTwilioMakeCall(try Auth0.FlowActionTwilioMakeCall.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("TWILIO") && json["action"] == .string("SEND_SMS") {
                    return .flowActionTwilioSendSms(try Auth0.FlowActionTwilioSendSms.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flowActionTwilioMakeCall(let value): try Auth0.FlowActionTwilioMakeCall.coder.json(value)
                case .flowActionTwilioSendSms(let value): try Auth0.FlowActionTwilioSendSms.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
