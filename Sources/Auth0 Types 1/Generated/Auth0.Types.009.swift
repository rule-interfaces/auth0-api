public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePhoneProviderSendTestResponseContent: Hashable, Sendable, JSON.Coded {
        public var code: Double?
        public var message: String?

        public init(code: Double? = nil, message: String? = nil) {
            self.code = code
            self.message = message
        }
    }
}

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePhoneTemplateTestNotificationResponseContent: Hashable, Sendable, JSON.Coded {
        public var message: String
        @Rest
        public var additional: [String: JSON]

        public init(message: String, additional: [String: JSON] = [:]) {
            self.message = message
            self.additional = additional
        }
    }
}
