public import Auth0_Types_1
public import Auth0_Types_4
public import JSON

extension Auth0 {
    public enum FlowActionJwt: Hashable, Sendable, JSON.Coded {
        indirect case flowActionJwtDecodeJwt(Auth0.FlowActionJwtDecodeJwt)
        indirect case flowActionJwtSignJwt(Auth0.FlowActionJwtSignJwt)
        indirect case flowActionJwtVerifyJwt(Auth0.FlowActionJwtVerifyJwt)
        case other(JSON)
    }
}

extension Auth0.FlowActionJwt {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("JWT") && json["action"] == .string("DECODE_JWT") {
                    return .flowActionJwtDecodeJwt(try Auth0.FlowActionJwtDecodeJwt.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("JWT") && json["action"] == .string("SIGN_JWT") { return .flowActionJwtSignJwt(try Auth0.FlowActionJwtSignJwt.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("JWT") && json["action"] == .string("VERIFY_JWT") {
                    return .flowActionJwtVerifyJwt(try Auth0.FlowActionJwtVerifyJwt.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flowActionJwtDecodeJwt(let value): try Auth0.FlowActionJwtDecodeJwt.coder.json(value)
                case .flowActionJwtSignJwt(let value): try Auth0.FlowActionJwtSignJwt.coder.json(value)
                case .flowActionJwtVerifyJwt(let value): try Auth0.FlowActionJwtVerifyJwt.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
