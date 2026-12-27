public import Auth0_Types_1
public import Auth0_Types_4
public import Auth0_Types_5
public import JSON

extension Auth0 {
    public enum FlowActionOtp: Hashable, Sendable, JSON.Coded {
        indirect case flowActionOtpGenerateCode(Auth0.FlowActionOtpGenerateCode)
        indirect case flowActionOtpVerifyCode(Auth0.FlowActionOtpVerifyCode)
        case other(JSON)
    }
}

extension Auth0.FlowActionOtp {
    public static var coder: Auth0.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("OTP") && json["action"] == .string("GENERATE_CODE") {
                    return .flowActionOtpGenerateCode(try Auth0.FlowActionOtpGenerateCode.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("OTP") && json["action"] == .string("VERIFY_CODE") {
                    return .flowActionOtpVerifyCode(try Auth0.FlowActionOtpVerifyCode.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flowActionOtpGenerateCode(let value): try Auth0.FlowActionOtpGenerateCode.coder.json(value)
                case .flowActionOtpVerifyCode(let value): try Auth0.FlowActionOtpVerifyCode.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
