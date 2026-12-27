public import Auth0_Types_1
public import Auth0_Types_4
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum FlowActionAuth0: Hashable, Sendable, JSON.Coded {
        indirect case flowActionAuth0CreateUser(Auth0.FlowActionAuth0CreateUser)
        indirect case flowActionAuth0GetUser(Auth0.FlowActionAuth0GetUser)
        indirect case flowActionAuth0UpdateUser(Auth0.FlowActionAuth0UpdateUser)
        indirect case flowActionAuth0SendRequest(Auth0.FlowActionAuth0SendRequest)
        indirect case flowActionAuth0SendEmail(Auth0.FlowActionAuth0SendEmail)
        indirect case flowActionAuth0SendSms(Auth0.FlowActionAuth0SendSms)
        indirect case flowActionAuth0MakeCall(Auth0.FlowActionAuth0MakeCall)
        case other(JSON)
    }
}

extension Auth0.FlowActionAuth0 {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("AUTH0") && json["action"] == .string("CREATE_USER") {
                    return .flowActionAuth0CreateUser(try Auth0.FlowActionAuth0CreateUser.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("AUTH0") && json["action"] == .string("GET_USER") {
                    return .flowActionAuth0GetUser(try Auth0.FlowActionAuth0GetUser.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("AUTH0") && json["action"] == .string("UPDATE_USER") {
                    return .flowActionAuth0UpdateUser(try Auth0.FlowActionAuth0UpdateUser.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("AUTH0") && json["action"] == .string("SEND_REQUEST") {
                    return .flowActionAuth0SendRequest(try Auth0.FlowActionAuth0SendRequest.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("AUTH0") && json["action"] == .string("SEND_EMAIL") {
                    return .flowActionAuth0SendEmail(try Auth0.FlowActionAuth0SendEmail.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("AUTH0") && json["action"] == .string("SEND_SMS") {
                    return .flowActionAuth0SendSms(try Auth0.FlowActionAuth0SendSms.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("AUTH0") && json["action"] == .string("MAKE_CALL") {
                    return .flowActionAuth0MakeCall(try Auth0.FlowActionAuth0MakeCall.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flowActionAuth0CreateUser(let value): try Auth0.FlowActionAuth0CreateUser.coder.json(value)
                case .flowActionAuth0GetUser(let value): try Auth0.FlowActionAuth0GetUser.coder.json(value)
                case .flowActionAuth0UpdateUser(let value): try Auth0.FlowActionAuth0UpdateUser.coder.json(value)
                case .flowActionAuth0SendRequest(let value): try Auth0.FlowActionAuth0SendRequest.coder.json(value)
                case .flowActionAuth0SendEmail(let value): try Auth0.FlowActionAuth0SendEmail.coder.json(value)
                case .flowActionAuth0SendSms(let value): try Auth0.FlowActionAuth0SendSms.coder.json(value)
                case .flowActionAuth0MakeCall(let value): try Auth0.FlowActionAuth0MakeCall.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
