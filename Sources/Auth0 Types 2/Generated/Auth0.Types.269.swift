public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamWebhookBasicAuth: Hashable, Sendable, JSON.Coded {
        public let method: Auth0.EventStreamWebhookBasicAuth.Method
        public var username: String

        public init(username: String) {
            self.username = username
            self.method = .basic
        }

        private init(method: Auth0.EventStreamWebhookBasicAuth.Method, username: String) {
            self.method = method
            self.username = username
        }
    }
}

extension Auth0.EventStreamWebhookBasicAuth.Method {
    public var description: String { rawValue }
}

extension Auth0.EventStreamWebhookBasicAuth {
    public enum Method: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case basic
    }
}
