public import Auth0_Types_1
public import Auth0_Types_5
public import JSON
public import JSON_Macros

extension Auth0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamWebhookDestination: Hashable, Sendable, JSON.Coded {
        public let type: Auth0.EventStreamWebhookDestination.TypeValue
        public var configuration: Auth0.EventStreamWebhookConfiguration

        public init(configuration: Auth0.EventStreamWebhookConfiguration) {
            self.configuration = configuration
            self.type = .webhook
        }

        private init(type: Auth0.EventStreamWebhookDestination.TypeValue, configuration: Auth0.EventStreamWebhookConfiguration) {
            self.type = type
            self.configuration = configuration
        }
    }
}

extension Auth0.EventStreamWebhookDestination.TypeValue {
    public var description: String { rawValue }
}

extension Auth0.EventStreamWebhookDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webhook
    }
}
