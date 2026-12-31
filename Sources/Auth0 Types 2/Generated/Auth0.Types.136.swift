public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowsVaultConnectioSetupOauthCode: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var code: String?
        @Rest
        public var additional: [String: JSON]

        public init(type: String? = nil, code: String? = nil, additional: [String: JSON] = [:]) {
            self.type = type
            self.code = code
            self.additional = additional
        }
    }
}
