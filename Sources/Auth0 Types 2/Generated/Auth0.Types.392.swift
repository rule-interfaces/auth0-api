public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormWidgetRecaptchaConfig: Hashable, Sendable, JSON.Coded {
        public var siteKey: String
        public var secretKey: String

        public init(siteKey: String, secretKey: String) {
            self.siteKey = siteKey
            self.secretKey = secretKey
        }
    }
}
