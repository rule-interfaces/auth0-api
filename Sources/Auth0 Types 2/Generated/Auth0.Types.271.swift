public import Auth0_Types_1
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamWebhookCustomHeaderAuth: Hashable, Sendable, JSON.Coded {
        public let method: Auth0.EventStreamWebhookCustomHeaderAuth.Method
        public var headerKey: String

        public init(headerKey: String) {
            self.headerKey = headerKey
            self.method = .customHeader
        }

        private init(method: Auth0.EventStreamWebhookCustomHeaderAuth.Method, headerKey: String) {
            self.method = method
            self.headerKey = headerKey
        }
    }
}

extension Auth0.EventStreamWebhookCustomHeaderAuth.Method {
    public var description: String { rawValue }
}

extension Auth0.EventStreamWebhookCustomHeaderAuth {
    public enum Method: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customHeader = "custom_header"
    }
}
