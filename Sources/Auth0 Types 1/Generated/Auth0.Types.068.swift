public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttackProtectionCaptchaRecaptchaV2ResponseContent: Hashable, Sendable, JSON.Coded {
        public var siteKey: String?
        @Rest
        public var additional: [String: JSON]

        public init(siteKey: String? = nil, additional: [String: JSON] = [:]) {
            self.siteKey = siteKey
            self.additional = additional
        }
    }
}
