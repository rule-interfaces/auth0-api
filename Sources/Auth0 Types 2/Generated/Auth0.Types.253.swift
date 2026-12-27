public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowActionOtpGenerateCodeParams: Hashable, Sendable, JSON.Coded {
        public var reference: String
        public var length: Int64

        public init(reference: String, length: Int64) {
            self.reference = reference
            self.length = length
        }
    }
}
