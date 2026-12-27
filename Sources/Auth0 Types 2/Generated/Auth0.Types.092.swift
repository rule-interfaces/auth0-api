public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenantSettingsPasswordPage: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var html: String?

        public init(enabled: Bool? = nil, html: String? = nil) {
            self.enabled = enabled
            self.html = html
        }
    }
}
