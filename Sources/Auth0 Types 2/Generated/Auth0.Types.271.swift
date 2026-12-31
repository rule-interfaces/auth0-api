public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamWebhookBearerAuth: Hashable, Sendable, JSON.Coded {
        public let method: Auth0.EventStreamWebhookBearerAuth.Method

        public init() {
            self.method = .bearer
        }

        private init(method: Auth0.EventStreamWebhookBearerAuth.Method) {
            self.method = method
        }
    }
}

extension Auth0.EventStreamWebhookBearerAuth.Method {
    public var description: String { rawValue }
}

extension Auth0.EventStreamWebhookBearerAuth {
    public enum Method: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bearer
    }
}
