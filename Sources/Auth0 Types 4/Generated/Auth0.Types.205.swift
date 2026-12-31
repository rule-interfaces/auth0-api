public import Auth0_Types_1
public import Auth0_Types_2
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionOtpVerifyCodeParams: Hashable, Sendable, JSON.Coded {
        public var reference: String
        public var code: Auth0.FlowActionOtpVerifyCodeParamsCode

        public init(reference: String, code: Auth0.FlowActionOtpVerifyCodeParamsCode) {
            self.reference = reference
            self.code = code
        }
    }
}
